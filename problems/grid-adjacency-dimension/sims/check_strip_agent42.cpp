#define main strip_main
#include "strip_agent42.cpp"
#undef main
#include <set>
#include <random>
#include <tuple>
using Sig=vector<pair<int,int>>;
Sig signat(const vector<U>& m,int w,int x,int r,int maxcol){Sig z;for(auto [dc,dr]:vector<pair<int,int>>{{-1,0},{1,0},{0,-1},{0,1}}){int y=x+dc,s=r+dr;if(y>=0&&y<=maxcol&&s>=0&&s<w&&(m[y]>>s&1))z.push_back({y,s});}sort(z.begin(),z.end());return z;}
void window(Engine& en,const vector<U>& m){int w=en.w;U c=m[2],d=m[3],e=m[4],R=0,P=0,R2=0,P2=0;set<Sig> earlier;
 for(int x=1;x<=2;++x)for(int r=0;r<w;++r)if(!(m[x]>>r&1)){auto s=signat(m,w,x,r,3);if(s.size())earlier.insert(s);if(x==2&&s==Sig{{3,r}})P|=1u<<r;}
 for(int r=0;r<w;++r)if(!(d>>r&1)){auto s=signat(m,w,3,r,3);if(s.size()&&earlier.count(s))R|=1u<<r;}
 int holes=0;bool valid=true;
 for(int r=0;r<w;++r)if(!(d>>r&1)){auto s=signat(m,w,3,r,4);if(s.empty())++holes;else if(!earlier.insert(s).second)valid=false;if(s==Sig{{4,r}})P2|=1u<<r;}
 int expected=valid&&holes<=1?holes:-1;assert(en.holes(c,d,R,e)==expected);
 for(int r=0;r<w;++r)if(!(e>>r&1)){auto s=signat(m,w,4,r,4);if(s.size()&&earlier.count(s))R2|=1u<<r;}
 assert(en.next(c,d,P,e)==en.encode(d,e,R2,P2));
}
pair<int,int> brute(int w,int n){int N=w*n;vector<U> adj(N);for(int i=0;i<N;++i)for(int j=0;j<N;++j)if(abs(i/w-j/w)+abs(i%w-j%w)==1)adj[i]|=1u<<j;int A=N,L=N;for(U D=0;D<(1u<<N);++D){int k=__builtin_popcount(D);if(k>=max(A,L))continue;vector<U> used;bool ok=true,empty=false;for(int i=0;i<N&&ok;++i)if(!(D>>i&1)){U s=D&adj[i];if(find(used.begin(),used.end(),s)!=used.end())ok=false;else used.push_back(s);if(!s)empty=true;}if(ok){A=min(A,k);if(!empty)L=min(L,k);}}return {A,L};}
int main(){uint64_t total=0;for(int w=1;w<=4;++w){Engine en(w);for(U x=0;x<(1u<<(5*w));++x){vector<U> m;for(int j=0;j<5;++j)m.push_back((x>>(j*w))&en.M);window(en,m);++total;}}mt19937 rng(4206);for(int w=5;w<=8;++w){Engine en(w);for(int k=0;k<20000;++k){vector<U> m(5);for(auto& x:m)x=rng()&en.M;window(en,m);++total;}}cout<<"Direct window checks: "<<total<<" PASS\n";int grids=0;for(int w=1;w<=5;++w){Engine en(w);en.build();auto v=en.init();for(int n=1;n*w<=20;++n){assert(en.finish(v)==brute(w,n));v=en.step(v);++grids;}}cout<<"Exhaustive rectangular masks: "<<grids<<" grids PASS\n";}
