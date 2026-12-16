#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <bitset>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <map>
using namespace std;constexpr int p=5,q=25,R=3250,MAX=13625;using BS=bitset<MAX>;using RS=bitset<R>;
int m(int x){x%=p;if(x<0)x+=p;return x;}int add(int a,int b){return m(a%p+b%p)+p*m(a/p+b/p);}int neg(int a){return m(-(a%p))+p*m(-(a/p));}int sub(int a,int b){return add(a,neg(b));}int mul(int a,int b){return m(a%p*(b%p)+2*(a/p)*(b/p))+p*m(a%p*(b/p)+a/p*(b%p));}
struct C{int b,mask,c0,c1,w;int deficit;array<int,q>cs,ls;vector<int>rows;RS activates;};vector<C>cs;vector<BS>adj,dom;vector<uint8_t>loss;array<array<BS,q>,q>at;vector<int>budgets;int anchorU=0,anchorV=0;long long nodes=0;vector<int>cur,bestset;int best=0;chrono::steady_clock::time_point tstart;int norm=0;
int id(int t,int c,int s){return (t*q+c)*p+s;}int typ(int b,int a){return q*q*p+b*p+a;}
void prep(){for(int b=0;b<q;b++){int j=m(1-b%p);if(!j)continue;int M=((1<<p)-1)^((1<<j)-1);for(int mask=M;mask;mask=(mask-1)&M){int w=__builtin_popcount(mask),U=p-1,V=p-1;for(int a=0;a<p;a++)if(mask>>a&1){U=min(U,a);V=min(V,m(-a-b%p));}for(int c0=0;c0<q;c0++)for(int c1=0;c1<q;c1++){
 int u=c0%p,v=c1%p;if(!u||!v||u>U||v>V)continue;if(w==1&&u+v<p-j+1)continue;
 C z{b,mask,c0,c1,w,u+v-(p-j)-1+(q-1)*(w-1)};for(int a=0;a<p;a++)if(mask>>a&1)z.rows.push_back(typ(b,a));
 for(int t=0;t<q;t++){z.cs[t]=add(add(mul(sub(1,t),c0),mul(t,c1)),mul(mul(t,sub(1,t)),b));int M=0;for(int a=0;a<p;a++)if(mask>>a&1){int s=m(a+mul(b,t)%p);M|=1<<s;z.rows.push_back(id(t,z.cs[t],s));}z.ls[t]=M;for(int s=0;s<p;s++)z.activates.set(id(t,z.cs[t],s));}cs.push_back(z);
 }}}
 cerr<<"candidates "<<cs.size()<<"\n";if(cs.size()>MAX)abort();dom.resize(R);for(int i=0;i<cs.size();i++)for(int r:cs[i].rows)dom[r].set(i);
 adj.resize(cs.size());loss.resize(cs.size()*cs.size());for(int i=0;i<cs.size();i++)for(int t=0;t<q;t++)at[t][cs[i].cs[t]].set(i);for(int i=0;i<cs.size();i++)for(int j=0;j<i;j++){const C&a=cs[i],&b=cs[j];if(a.b==b.b&&((a.mask&b.mask)||(a.c0==b.c0&&a.c1==b.c1)))continue;int n=0;bool ok=1;for(int t=0;t<q;t++)if(a.cs[t]==b.cs[t]){n++;if(a.ls[t]&b.ls[t]){ok=0;break;}}int l=(a.b==b.b?1:2)-n;if(ok&&l>=0&&a.deficit>=b.w*l&&b.deficit>=a.w*l){adj[i].set(j);adj[j].set(i);loss[i*cs.size()+j]=loss[j*cs.size()+i]=l;}}
 cerr<<"adj built\n";
}
void addrow(RS&req,RS&covered,int i){req.set(i);if(covered[i])req.reset(i);}
bool dfs(BS P,RS req,RS covered,int w,int s0,array<uint32_t,q>occ){nodes++;if(nodes%100000==0)cerr<<"nodes "<<nodes<<" best "<<best<<" depth "<<cur.size()<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-tstart).count()<<"\n";if(w>best){best=w;bestset=cur;if(best>=20)cerr<<"best weight "<<best<<" depth "<<cur.size()<<" nodes "<<nodes<<"\n";}
 if(req.none()){cerr<<"FOUND "<<w<<" nodes "<<nodes<<"\n";return true;}
 BS choices;int cnt=MAX+1;for(int r=req._Find_first();r<R;r=req._Find_next(r)){BS B=P&dom[r];int n=B.count();if(!n)return false;if(n<cnt){cnt=n;choices=B;if(n==1)break;}}
 // favor heavier groups at each mandatory row, then deterministic order
 for(int weight=4;weight>=1;weight--)for(int i=choices._Find_first();i<cs.size();i=choices._Find_next(i)){const C&z=cs[i];if(z.w!=weight)continue;int s=s0+(z.w==1&&z.b%p==0);int need=z.deficit;bool ok=1;for(int j=0;j<cur.size();j++){int L=loss[i*cs.size()+cur[j]];need-=L*cs[cur[j]].w;if(need<0||budgets[j]<L*z.w){ok=0;break;}}if(!ok)continue;
 auto oo=occ;BS PP=P&adj[i];for(int t=2;t<q;t++){uint32_t prev=oo[t];oo[t]|=1u<<z.cs[t];if(__builtin_popcount(oo[t])>10){ok=0;break;}if(prev!=oo[t]&&__builtin_popcount(oo[t])==10){BS U;uint32_t m=oo[t];while(m){int c=__builtin_ctz(m);m&=m-1;U|=at[t][c];}PP&=U;}}if(!ok)continue;
 RS cv=covered,rr=req;for(int r:z.rows){cv.set(r);rr.reset(r);}{for(int t=2;t<q;t++)for(int a=0;a<p;a++)if(!cv[id(t,z.cs[t],a)])rr.set(id(t,z.cs[t],a));}
 for(int j=0;j<cur.size();j++)budgets[j]-=loss[i*cs.size()+cur[j]]*z.w;cur.push_back(i);budgets.push_back(need);if(dfs(PP,rr,cv,w+z.w,s,oo))return true;cur.pop_back();budgets.pop_back();for(int j=0;j<cur.size();j++)budgets[j]+=loss[i*cs.size()+cur[j]]*z.w;}
 return false;
}
int main(int argc,char**argv){norm=argc>1?atoi(argv[1]):0;anchorU=norm/10;anchorV=norm%10;prep();RS req;BS P;for(int i=0;i<cs.size();i++)P.set(i);for(int b=0;b<q;b++){int j=m(1-b%p);if(!j)continue;for(int a=j;a<p;a++)req.set(typ(b,a));}
 {for(int t=0;t<2;t++)for(int c=0;c<q;c++)for(int s=0;s<p;s++)if(c%p&&c%p<=(t?m(-s):s))req.set(id(t,c,s));}
 int nb=2,na=4;for(int i=0;i<cs.size();i++){const C&z=cs[i];if(z.b==nb&&(z.mask>>na&1)&&(z.c0>=p||z.c1>=p||(norm&&(z.c0!=anchorU||z.c1!=anchorV))))P.reset(i);}
 tstart=chrono::steady_clock::now();bool ok=dfs(P,req,RS{},0,0,{});cerr<<"END "<<ok<<" nodes "<<nodes<<" best "<<best<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-tstart).count()<<"\n";for(int i:ok?cur:bestset){auto z=cs[i];cout<<z.b<<","<<z.mask<<","<<z.c0<<","<<z.c1<<"\n";}}
