<!DOCTYPE html>
<html lang="ru">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Dclothes — Оригинальная одежда и обувь</title>
  <style>
    :root {
      --bg: #ffffff;
      --surface: #f6f6f6;
      --surface-hover: #efefef;
      --text: #111111;
      --muted: #666666;
      --border: #e5e5e5;
      --accent: #111111;
      --accent-text: #ffffff;
      --tg: #229ED9;
      --radius: 16px;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
    }

    body {
      background-color: var(--bg);
      color: var(--text);
      line-height: 1.45;
      -webkit-font-smoothing: antialiased;
    }

    /* Header */
    header {
      position: sticky;
      top: 0;
      z-index: 40;
      background: rgba(255, 255, 255, 0.92);
      backdrop-filter: blur(12px);
      border-bottom: 1px solid var(--border);
      padding: 14px 20px;
    }

    .header-inner {
      max-width: 1360px;
      margin: 0 auto;
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
    }

    .brand-group {
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .logo {
      display: inline-flex;
      align-items: center;
      gap: 10px;
      text-decoration: none;
      color: var(--text);
      font-weight: 800;
      font-size: 20px;
      letter-spacing: -0.02em;
    }

    .logo-mark {
      width: 34px;
      height: 34px;
      border-radius: 10px;
      background: var(--accent);
      color: var(--accent-text);
      display: grid;
      place-items: center;
      font-size: 16px;
      font-weight: 800;
    }

    .badge-legit {
      font-size: 12px;
      font-weight: 600;
      padding: 4px 10px;
      border-radius: 999px;
      background: var(--surface);
      border: 1px solid var(--border);
    }

    .search-wrap {
      flex: 1 1 260px;
      max-width: 480px;
    }

    .search-input {
      width: 100%;
      padding: 10px 16px;
      border-radius: 999px;
      border: 1px solid var(--border);
      background: var(--surface);
      font-size: 14px;
      outline: none;
      transition: border-color 0.2s, background 0.2s;
    }

    .search-input:focus {
      background: var(--bg);
      border-color: var(--accent);
    }

    .header-actions {
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 6px;
      padding: 10px 16px;
      border-radius: 999px;
      font-size: 14px;
      font-weight: 600;
      border: 1px solid var(--border);
      background: var(--bg);
      color: var(--text);
      cursor: pointer;
      text-decoration: none;
      transition: opacity 0.15s, background 0.15s;
    }

    .btn:hover {
      background: var(--surface);
    }

    .btn-tg {
      background: var(--tg);
      border-color: var(--tg);
      color: #ffffff;
    }

    .btn-tg:hover {
      background: #1b8ec4;
      opacity: 1;
    }

    .btn-dark {
      background: var(--accent);
      border-color: var(--accent);
      color: var(--accent-text);
    }

    .btn-dark:hover {
      background: #262626;
      opacity: 1;
    }

    .btn-danger {
      background: #fff2f2;
      border-color: #ffd4d4;
      color: #c62828;
      padding: 6px 12px;
      font-size: 12px;
    }

    /* Filters */
    .toolbar {
      max-width: 1360px;
      margin: 18px auto 0;
      padding: 0 20px;
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
    }

    .chips {
      display: flex;
      flex-wrap: wrap;
      gap: 8px;
    }

    .chip {
      padding: 8px 14px;
      border-radius: 999px;
      border: 1px solid var(--border);
      background: var(--bg);
      color: var(--text);
      font-size: 13px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.15s;
    }

    .chip:hover {
      background: var(--surface);
    }

    .chip.active {
      background: var(--accent);
      color: var(--accent-text);
      border-color: var(--accent);
    }

    .size-select {
      padding: 8px 14px;
      border-radius: 999px;
      border: 1px solid var(--border);
      background: var(--surface);
      font-size: 13px;
      font-weight: 600;
      color: var(--text);
      outline: none;
      cursor: pointer;
    }

    /* Masonry Catalog */
    .container {
      max-width: 1360px;
      margin: 20px auto 60px;
      padding: 0 20px;
    }

    .masonry {
      column-count: 4;
      column-gap: 18px;
    }

    @media (max-width: 1100px) {
      .masonry {
        column-count: 3;
      }
    }

    @media (max-width: 720px) {
      .masonry {
        column-count: 2;
        column-gap: 12px;
      }
    }

    .card {
      break-inside: avoid;
      margin-bottom: 18px;
      border-radius: var(--radius);
      border: 1px solid var(--border);
      background: var(--bg);
      overflow: hidden;
      cursor: pointer;
      transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    .card:hover {
      transform: translateY(-3px);
      box-shadow: 0 10px 24px rgba(0, 0, 0, 0.06);
    }

    .card-img-wrap {
      position: relative;
      background: var(--surface);
    }

    .card-img-wrap img {
      width: 100%;
      display: block;
      object-fit: cover;
    }

    .card-tag {
      position: absolute;
      top: 10px;
      left: 10px;
      padding: 4px 10px;
      border-radius: 999px;
      background: rgba(17, 17, 17, 0.82);
      backdrop-filter: blur(4px);
      color: #ffffff;
      font-size: 11px;
      font-weight: 700;
    }

    .card-body {
      padding: 12px 14px 14px;
    }

    .card-brand {
      font-size: 11px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.04em;
      color: var(--muted);
    }

    .card-title {
      font-size: 15px;
      font-weight: 700;
      margin: 3px 0 8px;
    }

    .card-meta {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 8px;
    }

    .card-price {
      font-size: 15px;
      font-weight: 800;
    }

    .card-size {
      font-size: 12px;
      font-weight: 600;
      padding: 3px 8px;
      border-radius: 8px;
      background: var(--surface);
      color: var(--muted);
    }

    .empty-state {
      text-align: center;
      padding: 60px 20px;
      color: var(--muted);
      display: none;
    }

    /* Modals */
    .modal-backdrop {
      position: fixed;
      inset: 0;
      background: rgba(0, 0, 0, 0.55);
      backdrop-filter: blur(3px);
      display: none;
      align-items: center;
      justify-content: center;
      padding: 16px;
      z-index: 100;
    }

    .modal-backdrop.open {
      display: flex;
    }

    .modal {
      width: 100%;
      max-width: 680px;
      max-height: 90vh;
      overflow-y: auto;
      background: var(--bg);
      border-radius: 20px;
      padding: 24px;
      position: relative;
      box-shadow: 0 20px 50px rgba(0, 0, 0, 0.2);
    }

    .modal-close {
      position: absolute;
      top: 16px;
      right: 16px;
      width: 36px;
      height: 36px;
      border-radius: 50%;
      border: 1px solid var(--border);
      background: var(--surface);
      font-size: 20px;
      cursor: pointer;
      display: grid;
      place-items: center;
    }

    .detail-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 20px;
      align-items: start;
    }

    @media (max-width: 640px) {
      .detail-grid {
        grid-template-columns: 1fr;
      }
    }

    .detail-img {
      width: 100%;
      border-radius: 14px;
      background: var(--surface);
      object-fit: cover;
    }

    .admin-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 12px;
      margin-top: 14px;
    }

    @media (max-width: 560px) {
      .admin-grid {
        grid-template-columns: 1fr;
      }
    }

    .field {
      display: flex;
      flex-direction: column;
      gap: 5px;
      margin-bottom: 12px;
    }

    .field label {
      font-size: 12px;
      font-weight: 700;
      color: var(--muted);
    }

    .field input,
    .field select,
    .field textarea {
      padding: 10px 12px;
      border-radius: 10px;
      border: 1px solid var(--border);
      background: var(--surface);
      font-size: 14px;
      color: var(--text);
      outline: none;
    }

    .field input:focus,
    .field select:focus,
    .field textarea:focus {
      background: var(--bg);
      border-color: var(--accent);
    }

    .admin-list {
      margin-top: 20px;
      border-top: 1px solid var(--border);
      padding-top: 16px;
      display: flex;
      flex-direction: column;
      gap: 8px;
    }

    .admin-item {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
      padding: 10px 12px;
      border-radius: 12px;
      background: var(--surface);
      font-size: 13px;
    }
  </style>
</head>
<body>
  <header>
    <div class="header-inner">
      <div class="brand-group">
        <a href="#" class="logo" id="resetHome">
          <span class="logo-mark">D</span>
          <span>Dclothes</span>
        </a>
        <span class="badge-legit">100% Legit</span>
      </div>

      <div class="search-wrap">
        <input
          type="search"
          id="searchInput"
          class="search-input"
          placeholder="Поиск по бренду, модели или размеру..."
        />
      </div>

      <div class="header-actions">
        <button type="button" class="btn" id="openAdminBtn">Админ</button>
        <a
          href="https://t.me/kwq78"
          target="_blank"
          rel="noopener noreferrer"
          class="btn btn-tg"
        >
          Написать @kwq78
        </a>
      </div>
    </div>
  </header>

  <div class="toolbar">
    <div class="chips" id="categoryChips">
      <button type="button" class="chip active" data-category="all">Все вещи</button>
      <button type="button" class="chip" data-category="sneakers">Кроссовки</button>
      <button type="button" class="chip" data-category="outerwear">Верхняя одежда</button>
      <button type="button" class="chip" data-category="hoodies">Худи и свитшоты</button>
      <button type="button" class="chip" data-category="pants">Штаны и джинсы</button>
    </div>

    <select id="sizeSelect" class="size-select" aria-label="Фильтр по размеру">
      <option value="all">Размер: Любой</option>
      <option value="42 EU">42 EU</option>
      <option value="43 EU">43 EU</option>
      <option value="44 EU">44 EU</option>
      <option value="45 EU">45 EU</option>
      <option value="M">M</option>
      <option value="L">L</option>
      <option value="XL">XL</option>
      <option value="XXL">XXL</option>
    </select>
  </div>

  <main class="container">
    <div class="masonry" id="catalogGrid"></div>
    <div class="empty-state" id="emptyState">
      <p style="font-size: 16px; font-weight: 600; margin-bottom: 10px;">
        По вашему запросу ничего не найдено.
      </p>
      <button type="button" class="btn" id="clearFiltersBtn">Сбросить фильтры</button>
    </div>
  </main>

  <!-- Product Modal -->
  <div class="modal-backdrop" id="productModal" aria-hidden="true">
    <div class="modal">
      <button type="button" class="modal-close" id="closeProductModal" aria-label="Закрыть">&times;</button>
      <div id="productDetailContent"></div>
    </div>
  </div>

  <!-- Admin Modal -->
  <div class="modal-backdrop" id="adminModal" aria-hidden="true">
    <div class="modal">
      <button type="button" class="modal-close" id="closeAdminModal" aria-label="Закрыть">&times;</button>
      <h2 style="font-size: 20px; margin-bottom: 4px;">Управление витриной Dclothes</h2>
      <p style="font-size: 13px; color: var(--muted); margin-bottom: 14px;">
        Позиции сохраняются локально в вашем браузере.
      </p>

      <form id="addProductForm">
        <div class="admin-grid">
          <div class="field">
            <label for="pBrand">Бренд</label>
            <input type="text" id="pBrand" placeholder="Nike, Carhartt, Stüssy..." required />
          </div>
          <div class="field">
            <label for="pTitle">Название модели</label>
            <input type="text" id="pTitle" placeholder="Air Jordan 4 Retro" required />
          </div>
        </div>

        <div class="admin-grid">
          <div class="field">
            <label for="pCategory">Категория</label>
            <select id="pCategory">
              <option value="sneakers">Кроссовки</option>
              <option value="outerwear">Верхняя одежда</option>
              <option value="hoodies">Худи и свитшоты</option>
              <option value="pants">Штаны и джинсы</option>
            </select>
          </div>
          <div class="field">
            <label for="pSize">Размер</label>
            <input type="text" id="pSize" placeholder="44 EU или XL" required />
          </div>
        </div>

        <div class="admin-grid">
          <div class="field">
            <label for="pPrice">Цена (₽)</label>
            <input type="number" id="pPrice" placeholder="18900" min="1" required />
          </div>
          <div class="field">
            <label for="pCondition">Состояние</label>
            <input type="text" id="pCondition" placeholder="Новый с бирками" required />
          </div>
        </div>

        <div class="field">
          <label for="pImage">Ссылка на фото (URL)</label>
          <input type="url" id="pImage" placeholder="https://..." required />
        </div>

        <div class="field">
          <label for="pDesc">Описание и замеры</label>
          <textarea id="pDesc" rows="2" placeholder="Оригинал, комплект, замеры по запросу"></textarea>
        </div>

        <div style="display: flex; flex-wrap: wrap; gap: 10px;">
          <button type="submit" class="btn btn-dark">Добавить позицию</button>
          <button type="button" class="btn" id="resetDemoBtn">Вернуть базовый каталог</button>
        </div>
      </form>

      <div class="admin-list" id="adminList"></div>
    </div>
  </div>

  <script>
    const STORAGE_KEY = "dclothes_catalog_v1";

    const DEFAULT_ITEMS = [
      {
        id: 1,
        brand: "Nike",
        title: "Air Jordan 4 Retro Military Black",
        category: "sneakers",
        size: "44 EU",
        price: 26900,
        condition: "Deadstock • Оригинал",
        image: "https://images.unsplash.com/photo-1552346154-21d32810aba3?auto=format&fit=crop&w=900&q=80",
        desc: "Полный комплект с коробкой. 100% оригинал, любые проверки."
      },
      {
        id: 2,
        brand: "Carhartt WIP",
        title: "Detroit Jacket Black",
        category: "outerwear",
        size: "XL",
        price: 19500,
        condition: "Новый с бирками",
        image: "https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&w=900&q=80",
        desc: "Плотный органический канвас, свободный fit. Замеры отправлю в Telegram."
      },
      {
        id: 3,
        brand: "Stüssy",
        title: "Basic Stüssy Hoodie Ash Heather",
        category: "hoodies",
        size: "XXL",
        price: 15800,
        condition: "Новый с бирками",
        image: "https://images.unsplash.com/photo-1556821840-3a63f95609a7?auto=format&fit=crop&w=900&q=80",
        desc: "Оригинальное худи из плотного флиса, комфортная посадка."
      },
      {
        id: 4,
        brand: "New Balance",
        title: "9060 Rain Cloud Grey",
        category: "sneakers",
        size: "45 EU",
        price: 18900,
        condition: "Новые • Коробка",
        image: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=900&q=80",
        desc: "Максимальный комфорт на каждый день, оригинальная пара."
      },
      {
        id: 5,
        brand: "Polar Skate Co.",
        title: "Big Boy Jeans Dark Blue",
        category: "pants",
        size: "XL",
        price: 13400,
        condition: "Новые с бирками",
        image: "https://images.unsplash.com/photo-1541099649105-f69ad21f3246?auto=format&fit=crop&w=900&q=80",
        desc: "Свободный fit, плотный деним. По запросу пришлю точные замеры."
      }
    ];

    let items = loadItems();
    let activeCategory = "all";
    let activeSize = "all";
    let searchQuery = "";

    const catalogGrid = document.getElementById("catalogGrid");
    const emptyState = document.getElementById("emptyState");
    const productModal = document.getElementById("productModal");
    const adminModal = document.getElementById("adminModal");

    function loadItems() {
      try {
        const raw = localStorage.getItem(STORAGE_KEY);
        if (!raw) return [...DEFAULT_ITEMS];
        const parsed = JSON.parse(raw);
        return Array.isArray(parsed) && parsed.length ? parsed : [...DEFAULT_ITEMS];
      } catch {
        return [...DEFAULT_ITEMS];
      }
    }

    function saveItems() {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(items));
    }

    function formatPrice(num) {
      return Number(num).toLocaleString("ru-RU") + " ₽";
    }

    function renderCatalog() {
      const q = searchQuery.trim().toLowerCase();
      const filtered = items.filter((item) => {
        const matchCategory = activeCategory === "all" || item.category === activeCategory;
        const matchSize = activeSize === "all" || item.size.toLowerCase() === activeSize.toLowerCase();
        const matchSearch =
          !q ||
          item.brand.toLowerCase().includes(q) ||
          item.title.toLowerCase().includes(q) ||
          item.size.toLowerCase().includes(q);
        return matchCategory && matchSize && matchSearch;
      });

      catalogGrid.innerHTML = "";
      emptyState.style.display = filtered.length === 0 ? "block" : "none";

      filtered.forEach((item) => {
        const card = document.createElement("article");
        card.className = "card";
        card.innerHTML = `
          <div class="card-img-wrap">
            <span class="card-tag">${escapeHtml(item.condition)}</span>
            <img src="${escapeHtml(item.image)}" alt="${escapeHtml(item.title)}" loading="lazy" />
          </div>
          <div class="card-body">
            <div class="card-brand">${escapeHtml(item.brand)}</div>
            <div class="card-title">${escapeHtml(item.title)}</div>
            <div class="card-meta">
              <span class="card-price">${formatPrice(item.price)}</span>
              <span class="card-size">${escapeHtml(item.size)}</span>
            </div>
          </div>
        `;
        card.addEventListener("click", () => openProductModal(item));
        catalogGrid.appendChild(card);
      });
    }

    function openProductModal(item) {
      const msgText = encodeURIComponent(
        `Привет! Интересует с Dclothes: ${item.brand} ${item.title} (${item.size}) за ${formatPrice(item.price)}`
      );
      document.getElementById("productDetailContent").innerHTML = `
        <div class="detail-grid">
          <img src="${escapeHtml(item.image)}" alt="${escapeHtml(item.title)}" class="detail-img" />
          <div>
            <div class="card-brand">${escapeHtml(item.brand)}</div>
            <h2 style="font-size: 20px; margin: 4px 0 10px;">${escapeHtml(item.title)}</h2>
            <div style="font-size: 20px; font-weight: 800; margin-bottom: 10px;">${formatPrice(item.price)}</div>
            <p style="font-size: 13px; color: var(--muted); margin-bottom: 12px;">
              Размер: <strong style="color: var(--text);">${escapeHtml(item.size)}</strong> • ${escapeHtml(item.condition)}
            </p>
            <p style="font-size: 14px; margin-bottom: 18px;">${escapeHtml(item.desc || "Подробности в личке.")}</p>
            <a
              href="https://t.me/kwq78?text=${msgText}"
              target="_blank"
              rel="noopener noreferrer"
              class="btn btn-tg"
              style="width: 100%;"
            >
              Заказать в Telegram (@kwq78)
            </a>
          </div>
        </div>
      `;
      productModal.classList.add("open");
    }

    function renderAdminList() {
      const list = document.getElementById("adminList");
      list.innerHTML = "";
      items.forEach((item) => {
        const row = document.createElement("div");
        row.className = "admin-item";
        row.innerHTML = `
          <span><strong>${escapeHtml(item.brand)}</strong> ${escapeHtml(item.title)} • ${escapeHtml(item.size)} (${formatPrice(item.price)})</span>
          <button type="button" class="btn-danger" data-id="${item.id}">Удалить</button>
        `;
        row.querySelector("button").addEventListener("click", () => {
          items = items.filter((x) => x.id !== item.id);
          saveItems();
          renderCatalog();
          renderAdminList();
        });
        list.appendChild(row);
      });
    }

    function escapeHtml(str) {
      return String(str ?? "")
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;");
    }

    // Events
    document.querySelectorAll("#categoryChips .chip").forEach((chip) => {
      chip.addEventListener("click", () => {
        document.querySelectorAll("#categoryChips .chip").forEach((c) => c.classList.remove("active"));
        chip.classList.add("active");
        activeCategory = chip.dataset.category;
        renderCatalog();
      });
    });

    document.getElementById("sizeSelect").addEventListener("change", (e) => {
      activeSize = e.target.value;
      renderCatalog();
    });

    document.getElementById("searchInput").addEventListener("input", (e) => {
      searchQuery = e.target.value;
      renderCatalog();
    });

    document.getElementById("clearFiltersBtn").addEventListener("click", () => {
      activeCategory = "all";
      activeSize = "all";
      searchQuery = "";
      document.getElementById("searchInput").value = "";
      document.getElementById("sizeSelect").value = "all";
      document.querySelectorAll("#categoryChips .chip").forEach((c) => {
        c.classList.toggle("active", c.dataset.category === "all");
      });
      renderCatalog();
    });

    document.getElementById("resetHome").addEventListener("click", (e) => {
      e.preventDefault();
      document.getElementById("clearFiltersBtn").click();
      window.scrollTo({ top: 0, behavior: "smooth" });
    });

    document.getElementById("closeProductModal").addEventListener("click", () => {
      productModal.classList.remove("open");
    });

    productModal.addEventListener("click", (e) => {
      if (e.target === productModal) productModal.classList.remove("open");
    });

    document.getElementById("openAdminBtn").addEventListener("click", () => {
      renderAdminList();
      adminModal.classList.add("open");
    });

    document.getElementById("closeAdminModal").addEventListener("click", () => {
      adminModal.classList.remove("open");
    });

    adminModal.addEventListener("click", (e) => {
      if (e.target === adminModal) adminModal.classList.remove("open");
    });

    document.getElementById("addProductForm").addEventListener("submit", (e) => {
      e.preventDefault();
      const newItem = {
        id: Date.now(),
        brand: document.getElementById("pBrand").value.trim(),
        title: document.getElementById("pTitle").value.trim(),
        category: document.getElementById("pCategory").value,
        size: document.getElementById("pSize").value.trim(),
        price: Number(document.getElementById("pPrice").value),
        condition: document.getElementById("pCondition").value.trim(),
        image: document.getElementById("pImage").value.trim(),
        desc: document.getElementById("pDesc").value.trim()
      };
      items.unshift(newItem);
      saveItems();
      renderCatalog();
      renderAdminList();
      e.target.reset();
    });

    document.getElementById("resetDemoBtn").addEventListener("click", () => {
      items = [...DEFAULT_ITEMS];
      saveItems();
      renderCatalog();
      renderAdminList();
    });

    renderCatalog();
  </script>
</body>
</html>
