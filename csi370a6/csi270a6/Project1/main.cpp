// main.cpp
#include <iostream>

extern "C" void asmMain();


int main() {

	asmMain();

	std::cout << "If you see this and A is in RBX, it probbaly works (I think)" << std::endl;

	return 0;

}