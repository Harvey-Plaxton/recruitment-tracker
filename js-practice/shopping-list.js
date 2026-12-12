console.log("Shopping List Page")

const container = document.getElementById("page");

const controlsRow = document.createElement("div");
controlsRow.className = "controls";

const addItem = document.createElement("input");
addItem.id = "insert";
addItem.type = "text";
addItem.placeholder = "add item..."

const header = document.createElement("h2")
header.textContent = "Shopping List"
container.appendChild(header)


const btn = document.createElement("button");
btn.disabled = true;
btn.textContent = "Add to List";
btn.id = "add";
btn.type = "button";
btn.addEventListener('click', () => {
  const userText = addItem.value;
  addItem.value = "";
  const listItem = document.createElement("li");
  const itemText = document.createElement("span");
  itemText.textContent = userText;
  const removeBtn = document.createElement("button");
  removeBtn.textContent = "Remove";
  removeBtn.type = "button";
  removeBtn.className = "remove-btn";
  removeBtn.addEventListener("click", () => {
    listItem.remove();
  });
  listItem.className = "list-item";
  listItem.append(itemText, removeBtn);
  shoppingList.appendChild(listItem);
  btn.disabled = true;
});

addItem.addEventListener("input", () => {
  addItem.value === "" ? btn.disabled = true : btn.disabled = false;
})


const clearList = document.createElement("button");
clearList.textContent = "Clear List";
clearList.type = "button";
clearList.id = "clear";
clearList.addEventListener('click', () => {
  shoppingList.innerHTML = "";
})

const searchInput = document.createElement("input");
searchInput.id = "search";
searchInput.type = "text";
searchInput.placeholder = "Search list...";

controlsRow.append(addItem, btn, clearList,searchInput);
container.appendChild(controlsRow);

const shoppingList = document.createElement("ul");
shoppingList.id = "shopping";
container.appendChild(shoppingList);

searchInput.addEventListener("input", () => {
  const searchText = searchInput.value.toLowerCase();
  const items = shoppingList.querySelectorAll("li");

  items.forEach((item) => {
    // Look only at the <span> text so it ignores the word "Remove" on the button
    const itemName = item.querySelector("span").textContent.toLowerCase();

    if (itemName.includes(searchText)) {
      item.style.display = "flex"; // Show matching item
    } else {
      item.style.display = "none"; // Hide non-matching item
    }
  });
});

console.log(container.outerHTML)