let web3;
let contract;

const contractAddress = "YOUR_CONTRACT_ADDRESS";

const abi = YOUR_ABI_HERE;

async function connectWallet() {
    if (window.ethereum) {
        web3 = new Web3(window.ethereum);
        await window.ethereum.request({ method: "eth_requestAccounts" });
        contract = new web3.eth.Contract(abi, contractAddress);
        alert("Wallet Connected!");
    } else {
        alert("Please install MetaMask");
    }
}

async function addCertificate() {
    const hash = document.getElementById("certHash").value;
    const accounts = await web3.eth.getAccounts();

    await contract.methods.addCertificate(hash)
        .send({ from: accounts[0] });

    alert("Certificate Added to Blockchain!");
}

async function verifyCertificate() {
    const hash = document.getElementById("verifyHash").value;

    const result = await contract.methods.verifyCertificate(hash).call();

    if (result) {
        document.getElementById("result").innerText = "✅ Certificate is VALID";
    } else {
        document.getElementById("result").innerText = "❌ Certificate NOT FOUND";
    }
}
