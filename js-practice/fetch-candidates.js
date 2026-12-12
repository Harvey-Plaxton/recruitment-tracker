// Your JavaScript code here
async function fetchCandidates() {
  try{
    let response = await fetch("https://jsonplaceholder.typicode.com/users");
    let userData = await response.json();
    return userData.map(user => ({
      name: user.name,
      username: user.username,
      email: user.email,
      address: user.address,
      phone: user.phone,
      website: user.website,
      company: user.company
    }))
  } catch (error) {
    console.log("Error fetching user data:", error);
    return []
  }
}

async function main() {
  const candidates = await fetchCandidates();
  const filtered = candidates.filter(c => c.email.endsWith(".biz") || c.email.endsWith(".org"));
  console.log(`Loaded ${candidates.length}, kept ${filtered.length}`);
  console.log(filtered);
}

main()