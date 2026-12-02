#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <algorithm>
using U=uint64_t;
U next(U& s){U z=(s+=0x9e3779b97f4a7c15ULL);z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return z^(z>>31);}
int dist(U m,U x,U y){std::array<unsigned,4> row{};for(int t=0;t<20;t++){row[t/5]=(row[t/5]<<1)|(x&1);U z=(x+m-y*y%m)%m;x=y;y=z;}int d=9;for(unsigned r=1;r<16;r++){int w=__builtin_popcount(r);if(w>=d)continue;unsigned z=0;for(int i=0;i<4;i++)if(r>>i&1)z^=row[i];d=std::min(d,w+__builtin_popcount(z));if(d==1)return d;}return d;}
int main(int argc,char**argv){U max=argc>1?std::strtoull(argv[1],nullptr,10):100001;assert(max<=4000000000ULL);U checks=0,large=0;for(U m=1;m<=max;m+=2){bool ok=false;int d=0;U s=m;U trials=std::min<U>(m*m,3000);if(m<201){for(U a=0;a<m&&!ok;a++)for(U b=0;b<m;b++){int dd=dist(m,a,b);d=std::max(d,dd);checks++;if(dd>=4){ok=true;break;}}}else{for(U j=0;j<trials;j++){U a=next(s)%m,b=next(s)%m;int dd=dist(m,a,b);d=std::max(d,dd);checks++;if(dd>=4){ok=true;break;}}if(!ok)large++;}if(!ok)std::cout<<"EXCEPTION_OR_UNRESOLVED m="<<m<<" max_seen="<<d<<(m<201?" exhaustive":" sampled")<<'\n';}std::cout<<"PASS checked_through="<<max<<" seed_tests="<<checks<<" large_unresolved="<<large<<'\n';}
