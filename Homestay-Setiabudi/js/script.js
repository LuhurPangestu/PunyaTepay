const navbarNav = document.querySelector(".navbar-nav");
const menu = document.querySelector("#hamburger-menu");

if (navbarNav && menu) {
  menu.addEventListener("click", function (event) {
    event.preventDefault();
    const isOpen = navbarNav.classList.toggle("active");
    menu.setAttribute("aria-expanded", String(isOpen));
  });

  document.addEventListener("click", function (event) {
    if (!menu.contains(event.target) && !navbarNav.contains(event.target)) {
      navbarNav.classList.remove("active");
      menu.setAttribute("aria-expanded", "false");
    }
  });

  navbarNav.querySelectorAll("a").forEach((link) => {
    link.addEventListener("click", () => {
      navbarNav.classList.remove("active");
      menu.setAttribute("aria-expanded", "false");
    });
  });

  document.addEventListener("keydown", (event) => {
    if (event.key === "Escape" && navbarNav.classList.contains("active")) {
      navbarNav.classList.remove("active");
      menu.setAttribute("aria-expanded", "false");
      menu.focus();
    }
  });
}

const roomCards = [...document.querySelectorAll(".room-card")];
const roomSearch = document.querySelector("#roomSearch");
const roomFilters = [...document.querySelectorAll(".filter-chip")];
const roomCount = document.querySelector("#roomCount");
const roomEmpty = document.querySelector("#roomEmpty");

if (roomSearch && roomCount && roomEmpty && roomFilters.length) {
  let selectedFilter = "all";

  function updateRooms() {
    const query = roomSearch.value.trim().toLocaleLowerCase("id-ID");
    let visibleRooms = 0;

    roomCards.forEach((card) => {
      const matchesName = card.dataset.room
        .toLocaleLowerCase("id-ID")
        .includes(query);
      const matchesFilter =
        selectedFilter === "all" || card.dataset.category === selectedFilter;
      const isVisible = matchesName && matchesFilter;
      card.hidden = !isVisible;
      visibleRooms += Number(isVisible);
    });

    roomCount.textContent = `Menampilkan ${visibleRooms} dari ${roomCards.length} kamar`;
    roomEmpty.hidden = visibleRooms > 0;
  }

  roomSearch.addEventListener("input", updateRooms);
  roomFilters.forEach((filter) => {
    filter.addEventListener("click", () => {
      selectedFilter = filter.dataset.filter;
      roomFilters.forEach((button) => {
        const isSelected = button === filter;
        button.classList.toggle("active", isSelected);
        button.setAttribute("aria-pressed", String(isSelected));
      });
      updateRooms();
    });
  });
}

const imageDialog = document.querySelector("#imageDialog");
const dialogImage = document.querySelector("#dialogImage");
const dialogCaption = document.querySelector("#dialogCaption");
const dialogClose = imageDialog?.querySelector(".dialog-close");

if (imageDialog && dialogImage && dialogCaption && dialogClose) {
  document.querySelectorAll(".room-photo-button").forEach((button) => {
    button.addEventListener("click", () => {
      const image = button.querySelector("img");
      const roomName =
        button.closest(".room-card")?.dataset.room ??
        button.closest(".room-gallery")?.dataset.room;
      if (!image || !roomName) return;

      dialogImage.src = image.src;
      dialogImage.alt = image.alt || `Foto Kamar ${roomName}`;
      dialogCaption.textContent = image.alt || `Kamar ${roomName}`;
      imageDialog.showModal();
    });
  });

  dialogClose.addEventListener("click", () => imageDialog.close());
  imageDialog.addEventListener("click", (event) => {
    if (event.target === imageDialog) imageDialog.close();
  });
}