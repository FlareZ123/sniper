#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <algorithm>
using namespace std;
int pc(unsigned a){return __builtin_popcount(a);}
int main(int argc,char**argv){assert(argc==2);string dir=argv[1];ifstream in(dir+"g8.txt");ofstream out(dir+"g9.txt");assert(in&&out);array<unsigned,9>h{},g{};long long n=0,cand=0;while(in>>h[0]){for(int i=1;i<8;i++)in>>h[i];n++;int mn=8;for(int i=0;i<8;i++)mn=min(mn,pc(h[i]));for(unsigned mask=0;mask<256;mask++){int p=pc(mask);if(p>mn+1)continue;bool ok=true;for(int i=0;i<8;i++)if(pc(h[i])+((mask>>i)&1)<p){ok=false;break;}if(!ok)continue;for(int i=0;i<8;i++)g[i]=h[i]|(((mask>>i)&1)<<8);g[8]=mask;for(int i=0;i<9;i++)out<<g[i]<<(i==8?'\n':' ');cand++;}}assert(n==12346&&cand==605107&&out);cout<<n<<" "<<cand<<endl;}
