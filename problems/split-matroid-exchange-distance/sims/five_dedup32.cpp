#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;using Key=array<uint16_t,17>;
int main(int argc,char**argv){if(argc<3)return 1;vector<Key> v;for(int i=2;i<argc;i++){ifstream in(argv[i],ios::binary);Key k;long long n=0;while(in.read(reinterpret_cast<char*>(k.data()),sizeof(k))){v.push_back(k);n++;}cerr<<argv[i]<<" "<<n<<"\n";}sort(v.begin(),v.end());auto last=unique(v.begin(),v.end());v.erase(last,v.end());ofstream out(argv[1],ios::binary);out.write(reinterpret_cast<const char*>(v.data()),v.size()*sizeof(Key));cerr<<"unique "<<v.size()<<"\n";}
