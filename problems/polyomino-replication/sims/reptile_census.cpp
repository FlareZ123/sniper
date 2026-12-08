#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using P=pair<int,int>; using Shape=vector<P>; using M=uint64_t;
Shape orient(const Shape &s,int k){Shape a;int mx=100,my=100;for(auto [x,y]:s){if(k&1)x=-x;if(k&2)y=-y;if(k&4)swap(x,y);a.emplace_back(x,y);mx=min(mx,x);my=min(my,y);}for(auto& [x,y]:a){x-=mx;y-=my;}sort(a.begin(),a.end());return a;}
string key(const Shape &s){string ans;for(auto [x,y]:s){ans+=char(32+x);ans+=char(32+y);}return ans;}
Shape unkey(const string &s){Shape a;for(size_t i=0;i<s.size();i+=2)a.emplace_back(s[i]-32,s[i+1]-32);return a;}
string canon(const Shape&s){string z=key(orient(s,0));for(int k=1;k<8;++k)z=min(z,key(orient(s,k)));return z;}
vector<Shape> orientations(const Shape&s){set<Shape> tmp;for(int k=0;k<8;++k)tmp.insert(orient(s,k));return {tmp.begin(),tmp.end()};}
bool tile2(const Shape&s){int n=s.size();assert(n<=16);Shape t;for(auto [x,y]:s)for(int i=0;i<2;++i)for(int j=0;j<2;++j)t.emplace_back(2*x+i,2*y+j);sort(t.begin(),t.end());int idx[40][40];for(auto& row:idx)fill(begin(row),end(row),-1);for(int i=0;i<4*n;++i)idx[t[i].first+1][t[i].second+1]=i;
 vector<vector<M>> contain(4*n);for(auto a:orientations(s)){auto [x0,y0]=a[0];for(auto [x,y]:t){int dx=x-x0,dy=y-y0;M m=0;bool ok=true;for(auto [u,v]:a){int r=u+dx+1,c=v+dy+1;if(r<0||r>=40||c<0||c>=40||idx[r][c]<0){ok=false;break;}m|=M(1)<<idx[r][c];}if(ok)for(M z=m;z;z&=z-1)contain[__builtin_ctzll(z)].push_back(m);}}
 for(auto&v:contain){if(v.empty())return false;sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
 auto dfs=[&](auto&&self,M left,int depth)->bool{if(!left)return true;if(depth==3){for(M m:contain[__builtin_ctzll(left)])if(m==left)return true;return false;}int best=-1,bc=100000;for(M z=left;z;z&=z-1){int i=__builtin_ctzll(z),c=0;for(M m:contain[i])if((m&left)==m)++c;if(!c)return false;if(c<bc){bc=c;best=i;if(c==1)break;}}for(M m:contain[best])if((m&left)==m&&self(self,left^m,depth+1))return true;return false;};return dfs(dfs,n==16?~M(0):(M(1)<<(4*n))-1,0);}
int main(int argc,char**argv){int maxn=argc>1?stoi(argv[1]):12;assert(maxn<=16);unordered_set<string> shapes={"  "};const array<P,4>D={P{0,1},{0,-1},{1,0},{-1,0}};for(int n=1;n<=maxn;++n){vector<string> hits;for(auto& z:shapes)if(tile2(unkey(z)))hits.push_back(z);sort(hits.begin(),hits.end());cerr<<n<<" "<<shapes.size()<<" "<<hits.size()<<"\n";for(auto&z:hits){cout<<n;for(auto [x,y]:unkey(z))cout<<" "<<x<<","<<y;cout<<"\n";}cout.flush();if(n==maxn)break;unordered_set<string> nxt;for(auto&z:shapes){Shape a=unkey(z);set<P> adj;for(auto [x,y]:a)for(auto [dx,dy]:D)if(!binary_search(a.begin(),a.end(),P{x+dx,y+dy}))adj.emplace(x+dx,y+dy);for(auto p:adj){a.push_back(p);nxt.insert(canon(a));a.pop_back();}}shapes=move(nxt);}}
