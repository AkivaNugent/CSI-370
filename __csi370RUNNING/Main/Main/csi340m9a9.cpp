#include <iostream>
#include <fstream>
#include <string>

void encryptChar(char& c, int key) {
	__asm {
		mov esi, c             // load char address to esi
		mov al, [esi]          // value at address into al
		mov ebx, key           // move key into rbx
							   // start doing 'stuff' to it
		add al, 10
		xor al, 111
		rol al, 3
		not al
		xor al, bl

		mov[esi], al          // move value back into the address
	}

}
void decryptChar(char& c, int key) {
	__asm {
		mov esi, c             // load char address to esi
		mov al, [esi]          // value at address into al
		mov ebx, key           // move key into rbx
							   // start undoing 'stuff' to it
		xor al, bl
		not al
		ror al, 3
		xor al, 111
		sub al, 10

		mov[esi], al          // move value back into the address
	}

}

std::string readFromFile(std::ifstream& inputFile) {
	std::string content, line;
	bool firstLine = true;

	while (std::getline(inputFile, line)) {
		if (!firstLine) content += "\n";
		content += line;
		firstLine = false;
	}
	inputFile.close();
	return content;
}

int main() {
	std::string filename = "IO.txt";
	std::ifstream inputFile(filename);
	std::string content;
	char selection;
	int key;

	if (!inputFile) {
		std::cout << "Couldn't open" << filename << " :(" << std::endl;
		std::cout << "Dont look at me! This is an assmebly class, not a CPP class." << std::endl;
		return 1;
	}

	content = readFromFile(inputFile);

	std::cout << "encrypt or decrypt (E/D): ";
	std::cin >> selection;

	std::cout << "Enter encryption key (pick a number (and remember it)): ";
	std::cin >> key;

	if (selection == 'e' || selection == 'E') {
		std::cout << "Encrypting..." << std::endl;
		for (char& c : content) encryptChar(c, key);
		std::cout << "*oven ding* Encrypted! " << std::endl;
	}
	else if (selection == 'd' || selection == 'D') {
		std::cout << "Decrypting..." << std::endl;
		for (char& c : content) decryptChar(c, key);
		std::cout << "*oven ding* Decrypted! " << std::endl;
	}


	std::ofstream outputFile(filename);
	outputFile << content;
	outputFile.close();
	std::cout << "content written back to " << filename << std::endl;

	std::cout << "content is also written here: " << std::endl;
	std::cout << std::endl;
	std::cout << content << std::endl;


	return 0;
}