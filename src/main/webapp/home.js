const url = "https://jsonfakery.com/movies/paginated";

const popup = document.querySelector(".popup");
const popupImg = document.querySelector("#popup-img");
const close = document.querySelector("#close");
const title = document.querySelector(".title");
const description = document.querySelector("#desc");

let allmovies = [];
let container;

function displayMovies(movies) {
    container = document.querySelector("#movies");
    container.innerHTML = '';

    movies.forEach(movie => {
        const card = document.createElement("div");

       
        card.innerHTML = `
            <img src="${movie.poster_path}" width="200px"><br>
            <p>${movie.original_title}</p>
        `;

        const imgElement = card.querySelector("img");

        imgElement.addEventListener("click", () => {
            console.log("CLICKED:", movie.original_title);

            openPopup(movie);

            
            const fullImage = movie.poster_path;

            console.log("SENDING DATA →");
            console.log("Title:", movie.original_title);
            console.log("Image:", fullImage);

            fetch("/Netflixx/savehistory.jsp", {
                method: "POST",
                credentials: "same-origin",  
                headers: {
                    "Content-Type": "application/x-www-form-urlencoded"
                },
                body: `title=${encodeURIComponent(movie.original_title)}&image=${encodeURIComponent(fullImage)}`
            })
            .then(res => {
                console.log("Response Status:", res.status);
                return res.text();
            })
            .then(data => {
                console.log("Server Response:", data);
            })
            .catch(err => {
                console.log("FETCH ERROR:", err);
            });
        });

        container.appendChild(card);
    });
}

function openPopup(movie) {
    popup.style.display = "flex";
    document.body.style.overflow = "hidden";

   
    popupImg.src = movie.poster_path;

    title.innerHTML = movie.original_title;
    description.innerHTML = `
        ${movie.overview} <br>
        Release date: ${movie.release_date} <br>
        Rating: ${movie.vote_average}
    `;
}

async function getdata(url) {
    try {
        const response = await fetch(url);
        const data = await response.json();

        allmovies = data.data;

        console.log("Movies Loaded:", allmovies.length);
        console.log("Sample Movie:", allmovies[0]); 

        displayMovies(allmovies);
    } catch (error) {
        alert("Something went wrong");
        console.log("DATA FETCH ERROR:", error);
    }
}

getdata(url);

const search = document.querySelector("#search");

search.addEventListener("input", () => {
    const searchvalue = search.value.toLowerCase();

    const filteredmovies = allmovies.filter(item =>
        item.original_title.toLowerCase().includes(searchvalue)
    );

    displayMovies(filteredmovies);
});

function closePopup() {
    popup.style.display = "none";
    document.body.style.overflow = "auto";
}

close.addEventListener("click", closePopup);

popup.addEventListener("click", (e) => {
    if (e.target === popup) {
        closePopup();
    }
});
