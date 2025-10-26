const { Web3 } = require('web3');
const fs = require('fs');

// Your private key and password
const PRIVATE_KEY = '0x2785b92a7aaa887dcb2ee587eee69fc66a57074891003442d28a0858fbe91873';
const PASSWORD = 'test';

async function createKeystore() {
  try {
    const web3 = new Web3();
    
    // Encrypt the private key
    const keystore = await web3.eth.accounts.encrypt(PRIVATE_KEY, PASSWORD, {
      kdf: 'scrypt',
      n: 8192, r: 8, p: 1, dklen: 32
    });
    
    // Write to file
    fs.writeFileSync('./config/keys/local-signer.json', JSON.stringify(keystore), 'utf8');
    
    console.log('Keystore created successfully!');
    console.log('Private key:', PRIVATE_KEY);
    console.log('Password: test');
    console.log('File: config/keys/local-signer.json');
    
    // Verify it works
    const decryptedAccount = await web3.eth.accounts.decrypt(keystore, PASSWORD);
    console.log('Wallet address:', decryptedAccount.address);
    
  } catch (error) {
    console.error('Error:', error.message);
  }
}

createKeystore();
