#include "../../agent26_h4/phase_fast.hpp"
extern "C" int phase_ok_fast(const char*const*words,int n,int m,int rev){std::vector<std::string>C;for(int i=0;i<n;i++)C.emplace_back(words[i]);return phase_functional(C,m,rev);}
