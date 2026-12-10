// Enumerate all one-b bases, modulo reversal, and all individually admissible
// positive-score candidates for the selected (marker exponent, tail degree).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std; using W=int;
int len(W w){return 31-__builtin_clz((unsigned)w);}
int bc(W w){return __builtin_popcount((unsigned)w)-1;}
int ac(W w){return len(w)-bc(w);}
W word(int a,int c){W w=1;for(int i=0;i<a;++i)w<<=1;w=w*2+1;for(int i=0;i<c;++i)w<<=1;return w;}
W reversew(W w){W v=1;for(int i=0;i<len(w);++i)v=2*v+((w>>i)&1);return v;}
W cmp(W x,W y){int a=len(x),b=len(y);if(a>b){swap(a,b);swap(x,y);}int k=b-a;if((y>>k)!=x)return 0;return (1<<k)|(y&((1<<k)-1));}
struct SP {
 array<unsigned,65536> mark{};unsigned epoch=0;vector<W> q;
 bool push(W x){if(x==1)return false;if(x&&mark[x]!=epoch){assert(x>0&&x<(int)mark.size());mark[x]=epoch;q.push_back(x);}return true;}
 bool add(const vector<W>& C,const vector<W>& R,W w,vector<W>* res=nullptr){++epoch;if(!epoch){mark.fill(0);++epoch;}q.clear();for(W r:R)assert(push(r));
  for(W v:C)if(!push(cmp(v,w)))return false;
  for(W r:R)if(!push(cmp(r,w)))return false;
  for(size_t p=R.size();p<q.size();++p){W r=q[p];if(!push(cmp(r,w)))return false;for(W v:C)if(!push(cmp(r,v)))return false;}
  if(res)*res=q;return true;
 }
} sp;
vector<W> low,high,base;int m,S,j,rs;long long nbase=0;
void emit(const vector<W>& R){
 vector<W> V=base,U;for(W v:V)U.push_back(reversew(v));sort(V.begin(),V.end());sort(U.begin(),U.end());if(U<V)return;++nbase;
 for(W w:V)cout<<w<<' ';cout<<"0";
 for(W w:high)if(sp.add(base,R,w))cout<<' '<<w;
 cout<<'\n';
}
void dfs(int i,const vector<W>& R,int used){emit(R);for(int k=i;k<(int)low.size();++k){int a=ac(low[k]);if(a<=rs&&(used>>a&1))continue;vector<W> T;if(sp.add(base,R,low[k],&T)){base.push_back(low[k]);dfs(k+1,T,used|(1<<a));base.pop_back();}}}
int main(int argc,char**argv){assert(argc==5);m=atoi(argv[1]);j=atoi(argv[2]);S=atoi(argv[3]);rs=atoi(argv[4]);assert(rs>=0&&rs<=4);assert(m>=0&&m<=S&&j>=1&&j<=5&&S>=2&&S<=8);for(int a=1;a<=5;++a)for(int i=0;i<=a;++i)low.push_back(word(i,a-i));
 for(int n=3;n<=5+S;++n)for(W w=1<<n;w<1<<(n+1);++w)if(ac(w)>=1&&ac(w)<=5&&bc(w)>=2&&bc(w)<=S&&(ac(w)<j||n<=j+S))high.push_back(w);
 if(m)base={(1<<(m+1))-1};dfs(0,{},0);cerr<<"m="<<m<<" j="<<j<<" S="<<S<<" bases="<<nbase<<" high="<<high.size()<<"\n";
 return 0;
}
