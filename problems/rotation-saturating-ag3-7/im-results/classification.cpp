#include <bits/stdc++.h>
using namespace std;
// Orbits in eigen-coordinates R(a,b,c)=(a,2b,4c).
struct P{int a,b,c;};
int id(P p){return 49*p.a+7*p.b+p.c;}
P pt(int x){return {x/49,x/7%7,x%7};}
int rot(int x){auto p=pt(x);return id({p.a,2*p.b%7,4*p.c%7});}
int lin(int x,int y,int t){auto p=pt(x),q=pt(y);return id({(p.a+t*(q.a-p.a)+42)%7,(p.b+t*(q.b-p.b)+42)%7,(p.c+t*(q.c-p.c)+42)%7});}
using B=__uint128_t;
int orb[343];vector<vector<int>> O;B pairmask[119][119],selfmask[119];
B bit(int i){return B(1)<<i;}
int count(B x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
void init(){fill(orb,orb+343,-1);for(int x=0;x<343;x++)if(orb[x]<0){int k=O.size();vector<int> o;int y=x;do{o.push_back(y);orb[y]=k;y=rot(y);}while(y!=x);O.push_back(o);}assert(O.size()==119);for(int i=0;i<119;i++)for(int j=i;j<119;j++){B b=0;for(int x:O[i])for(int y:O[j])if(x!=y)for(int t=0;t<7;t++)b|=bit(orb[lin(x,y,t)]);pairmask[i][j]=pairmask[j][i]=b;if(i==j)selfmask[i]=b;}}
B cover(const vector<int>&s){B b=0;for(int i=0;i<(int)s.size();i++)for(int j=0;j<=i;j++)b|=pairmask[s[i]][s[j]];return b;}
int main(){init();vector<int> f,n;for(int i=0;i<119;i++)(O[i].size()==1?f:n).push_back(i);assert(f.size()==7&&n.size()==112&&O[f[0]][0]==0);for(int k=3;k<=4;k++){int l=14-3*k;uint64_t total=0,sol=0;int best=0;for(int m=1;m<128;m+=2){if(__builtin_popcount((unsigned)m)!=l)continue;vector<int>s;for(int i=0;i<7;i++)if(m>>i&1)s.push_back(f[i]);B b=cover(s);auto dfs=[&](auto&& dfs,int start,int left,B b)->void{if(left==0){total++;int c=count(b);best=max(best,c);if(c==119)++sol;return;}for(int j=start;j<=(int)n.size()-left;j++){int x=n[j];B bb=b|selfmask[x];for(int y:s)bb|=pairmask[x][y];s.push_back(x);dfs(dfs,j+1,left-1,bb);s.pop_back();}};dfs(dfs,0,k,b);}cout<<k<<" "<<l<<" "<<total<<" "<<best<<" "<<sol<<" "<<sol*7/l<<"\n";if(k==3)assert(total==3418800&&best==103&&sol==0);else assert(total==37264920&&best==119&&sol==144);}
vector<P> w={{0,0,0},{1,0,0},{2,1,1},{3,1,1},{5,1,6},{6,1,6}};vector<int>s;for(auto p:w)s.push_back(orb[id(p)]);assert(count(cover(s))==119);sort(s.begin(),s.end());set<vector<int>>images;int stab=0;for(int a=1;a<7;a++)for(int b=1;b<7;b++)for(int c=1;c<7;c++)for(int d=0;d<7;d++)for(int e=0;e<2;e++){vector<int> t;for(auto p:w){if(e)swap(p.b,p.c);t.push_back(orb[id({(a*p.a+d)%7,b*p.b%7,c*p.c%7})]);}sort(t.begin(),t.end());assert(count(cover(t))==119);images.insert(t);stab+=t==s;}cout<<"images "<<images.size()<<" stabilizer "<<stab<<"\n";assert(images.size()==504&&stab==6);}
