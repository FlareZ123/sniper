#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
using namespace std;int pc(unsigned a){return __builtin_popcount(a);}
int main(int argc,char**argv){string root=argc>1?argv[1]:"./";ifstream in(root+"g8.txt");ofstream out(root+"g9.txt");assert(in&&out);array<unsigned,8>h{};int base=0;long long n=0;while(in>>h[0]){for(int i=1;i<8;i++)in>>h[i];base++;int mn=8;for(int i=0;i<8;i++)mn=min(mn,pc(h[i]));for(unsigned mask=0;mask<256;mask++){int p=pc(mask);if(p>mn+1)continue;bool ok=true;for(int i=0;i<8;i++)if(pc(h[i])+((mask>>i)&1)<p){ok=false;break;}if(!ok)continue;for(int i=0;i<8;i++)out<<(h[i]|(((mask>>i)&1)<<8))<<' ';out<<mask<<'\n';n++;}}assert(base==12346&&n==605107);cerr<<"q9 augmentation candidates="<<n<<"\n";}
