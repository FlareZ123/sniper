#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;using U=uint64_t;
vector<int> unpack(U x){vector<int> f{0,1,2,3,4,5,6};while(x){f.push_back(x&511);x>>=9;}return f;}
U pack(vector<int> f){sort(f.begin()+7,f.end());U r=0;for(int j=f.size()-1;j>=7;j--)r=(r<<9)|f[j];return r;}
int main(){unordered_set<U> L{0};bool foundEdge=false,foundSquare=false;for(int k=0;k<=6;k++){unordered_set<U> N;long long iso=0,ef=0,sf=0;vector<int> ew,sw,er,sr;pair<int,int> ep;array<int,4> sp;for(U key:L){auto f=unpack(key);array<bool,512> in{};int bits=0;for(int x:f)in[x]=true,bits|=x;int d=bit_width((unsigned)bits);bool good=true;for(int x:f)for(int y:f)if(x!=y){int z=x^y;bool step=false;while(z){int b=z&-z;z^=b;if(in[x^b]){step=true;break;}}if(!step){good=false;break;}}if(good){++iso;vector<int> roots;for(int r:f){bool ok=true;for(int a:f)for(int b:f)if(!in[(r&a)|(r&b)|(a&b)]){ok=false;break;}if(ok)roots.push_back(r);}if(!roots.empty()&&!foundEdge){for(int r:roots)for(int i=0;i<d;i++){int b=1<<i,v=r^b;if(!in[v]||find(roots.begin(),roots.end(),v)!=roots.end())continue;bool good=true;for(int t:roots)if(t!=r&&((t^r)&b)==0)good=false;if(good){++ef;if(ew.empty()){ew=f;er=roots;ep={r,v};}}}}if(roots.size()==3&&!foundSquare){for(int a:f)for(int i=0;i<d;i++)for(int j=i+1;j<d;j++){int b=1<<i,c=1<<j;if((a&(b|c))!=0)continue;array<int,4>S{a,a^b,a^c,a^b^c};if(!in[S[1]]||!in[S[2]]||!in[S[3]])continue;bool good=true;for(int r:roots)if(find(S.begin(),S.end(),r)==S.end())good=false;if(good){++sf;if(sw.empty()){sw=f;sr=roots;sp=S;}}}}}
if(k<6)for(int x:f)for(int i=0;i<=d;i++){int y=x^(1<<i);if(y<8||in[y])continue;auto g=f;g.push_back(y);N.insert(pack(g));}}
cout<<"n="<<7+k<<" normalized="<<L.size()<<" isometric="<<iso<<" edgeFilters="<<ef<<" squareFilters="<<sf<<"\n";if(!ew.empty()){cout<<"EDGE ";for(int x:ew)cout<<x<<",";cout<<" roots ";for(int x:er)cout<<x<<",";cout<<" edge "<<ep.first<<","<<ep.second<<"\n";foundEdge=true;}if(!sw.empty()){cout<<"SQUARE ";for(int x:sw)cout<<x<<",";cout<<" roots ";for(int x:sr)cout<<x<<",";cout<<" square ";for(int x:sp)cout<<x<<",";cout<<"\n";foundSquare=true;}if(foundEdge&&foundSquare)break;L.swap(N);}}
