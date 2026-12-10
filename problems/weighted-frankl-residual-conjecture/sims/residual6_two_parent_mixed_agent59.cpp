#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <unordered_map>
#include <vector>
using namespace std;using U=uint32_t;using W=uint64_t;
const int INF=100000000;
int pc(W x){return __builtin_popcountll(x);}int sb(W x){assert(x);return __builtin_ctzll(x);}int last(U x){assert(x);return 31-__builtin_clz(x);}
// enumerate all closed families inside 'rem' and containing the closed initial family.
template<class F> void en(U inc,U rem,const F& f){if(!rem){f(inc);return;}int x=last(rem);U bit=1u<<x;rem^=bit;if(inc&bit){en(inc,rem,f);return;}en(inc,rem,f);U next=inc|bit;for(U m=inc;m;m&=m-1)next|=1u<<(x&sb(m));en(next,rem,f);}
vector<U> fam[5];
struct Case{int q[2],s[2],u[2],gamma[2],Q,t,add,root[2]={-1,-1}; // add=0,1 new parent; add=2 free root
 int parent[5]={-1,-1,-1,-1,-1};int rootmask=0,parentmask=0;U allowed=0,mandatory=1,allowedE=0,mandatoryE=1;int coefH[32]{},coefE[32]{},maxw[32]{},mul[2]{},M=0;};
Case build(int q1,int q2,int s1,int s2,int u1,int u2,int add){Case c;c.q[0]=q1;c.q[1]=q2;c.s[0]=s1;c.s[1]=s2;c.u[0]=u1;c.u[1]=u2;c.gamma[0]=q2;c.gamma[1]=q1;c.Q=q1*q2;c.t=s1+s2;c.add=add;int n=0;
 for(int j=0;j<2;j++)if(c.u[j]){c.root[j]=n;c.parentmask|=1<<n;c.rootmask|=1<<n;c.mandatory|=1u<<(1<<n);++n;}int f=5-c.t-u1-u2;assert(f>=0);for(int i=0;i<f;i++){c.rootmask|=1<<n;c.mandatory|=1u<<(1<<n);n++;}for(int j=0;j<2;j++)for(int i=0;i<c.s[j];i++){c.parent[n]=j;if(c.u[j])c.mandatory|=1u<<((1<<n)|(1<<c.root[j]));else if(add==j)c.mandatoryE|=1u<<(1<<n);n++;}assert(n==5);
 for(int j=0;j<2;j++){c.mul[j]=c.gamma[j]*(c.q[j]-c.s[j]);c.M+=c.mul[j];}
 int d=6-u1-u2-(add<2);for(int x=0;x<32;x++){bool h=true,e=true;for(int i=0;i<5;i++)if((x>>i&1)&&c.parent[i]>=0){int j=c.parent[i];if(c.root[j]<0||!(x>>c.root[j]&1)){h=false;if(add!=j)e=false;}}if(h)c.allowed|=1u<<x;if(e)c.allowedE|=1u<<x;c.coefH[x]=d-2*pc(x&~c.parentmask);c.coefE[x]=c.coefH[x]-2*(add==2);for(int j=0;j<2;j++)if(c.root[j]>=0&&(x>>c.root[j]&1)&&c.mul[j])c.maxw[x]=max(c.maxw[x],c.gamma[j]);}return c;}
int base(const Case&c,U H){int z=c.M*pc(H);for(U m=H;m;m&=m-1){int x=sb(m);for(int j=0;j<2;j++)if(c.root[j]>=0&&(x>>c.root[j]&1))z-=c.mul[j];}return z;}
int crude(const Case&c,U H){int z=base(c,H);for(U m=c.allowed&~H;m;m&=m-1)z-=c.maxw[sb(m)];return z;}
struct Search{U nb[32]{},labels[32]{};unordered_map<W,bool> memo;
 U component(U S,int v){U C=1u<<v,F=C;while(F){int x=sb(F);F&=F-1;U add=nb[x]&S&~C;C|=add;F|=add;}return C;}
 U conflict(U S){while(S){U C=component(S,sb(S));S&=~C;U inter=~U(0);for(U x=C;x;x&=x-1)inter&=labels[sb(x)];if(inter)continue;bool change=true;while(change){change=false;for(U x=C;x;x&=x-1){U D=C^(x&-x);if(!D)continue;U i=~U(0);for(U y=D;y;y&=y-1)i&=labels[sb(y)];if(!i&&component(D,sb(D))==D){C=D;change=true;break;}}}return C;}return 0;}
 bool feasible(U S,int budget){U C=conflict(S);if(!C)return true;if(!budget)return false;W key=(W(budget)<<32)|S;auto it=memo.find(key);if(it!=memo.end())return it->second;for(U x=C;x;x&=x-1)if(feasible(S^(x&-x),budget-1))return memo[key]=true;return memo[key]=false;}
};
// Given compatible candidates, lower bound weighted local trace score by threshold deletions.
int exactlower(const Case&c,U H,U cand){int z=base(c,H);for(U m=cand;m;m&=m-1)z-=c.maxw[sb(m)];if(z>=0)return z;vector<int> levels;for(int j=0;j<2;j++)if(c.root[j]>=0&&c.mul[j])levels.push_back(c.gamma[j]);sort(levels.begin(),levels.end());levels.erase(unique(levels.begin(),levels.end()),levels.end());int prev=0;for(int lev:levels){U labels=0;for(int j=0;j<2;j++)if(c.root[j]>=0&&c.mul[j]&&c.gamma[j]>=lev)labels|=1u<<c.root[j];U R=0;for(U m=cand;m;m&=m-1)if(sb(m)&labels)R|=m&-m;Search s;for(U m=R;m;m&=m-1){int x=sb(m);s.labels[x]=x&labels;for(U n=R;n;n&=n-1){int y=sb(n);if(x!=y&&!(H>>(x&y)&1))s.nb[x]|=1u<<y;}}int k=0,need=(-z+lev-prev-1)/(lev-prev);for(;k<need;k++)if(s.feasible(R,k))break;z+=k*(lev-prev);if(z>=0)return z;prev=lev;}return z;}
struct Result{uint64_t nodes=0,baselines=0,refines=0,full=0,Efam=0;int mn=INF,fail=0;U wh=0,we=0;};
void verify(const Case&c,U H,Result&r){++r.baselines;U A=0,C=0;for(U m=c.allowedE;m;m&=m-1){int x=sb(m);bool ok=true;for(U h=H;h;h&=h-1)if(!(H>>(x&sb(h))&1)){ok=false;break;}if(ok){A|=m&-m;if((c.allowed>>x&1)&&!(H>>x&1)&&c.maxw[x])C|=m&-m;}}
 // Candidate child traces not satisfying the new-root implication may still be allowed in S.
 // allowed is a subset of allowedE, so all compatible active candidates are in A.
 assert((c.allowed&~c.allowedE)==0);
 if(c.mandatoryE&~A)return; // impossible baseline when adding a root with mandatory new child cores
 int b=base(c,H),L=b;for(U m=C;m;m&=m-1)L-=c.maxw[sb(m)];if(L>=0)return; // Phi already nonnegative by separate certificate
 L=exactlower(c,H,C);if(L>=0)return;
 int ph=0;for(U m=H;m;m&=m-1)ph+=c.coefH[sb(m)];int scale=4*c.Q,k=6-c.t;int z=scale*ph+k*b;for(U m=C;m;m&=m-1)z-=k*c.maxw[sb(m)];int co[32];for(int x=0;x<32;x++)co[x]=scale*c.coefE[x]+k*((C>>x&1)?c.maxw[x]:0);
 int v=z;for(U m=A;m;m&=m-1){int x=sb(m);if((c.mandatoryE>>x&1)||co[x]<0)v+=co[x];}if(v>=0){r.mn=min(r.mn,v);return;}++r.refines;
 // Split the extension fiber by fixed present-parent set.  Project to all other labels.
 int parentlabels[2],np=0,freeLabels[5],nf=0;for(int i=0;i<5;i++){if(c.parentmask>>i&1)parentlabels[np++]=i;else freeLabels[nf++]=i;}assert(nf<=4);int baseP[4]={};for(int m=0;m<(1<<np);m++)for(int j=0;j<np;j++)if(m>>j&1)baseP[m]|=1<<parentlabels[j];int exp[16]={};for(int x=0;x<(1<<nf);x++)for(int j=0;j<nf;j++)if(x>>j&1)exp[x]|=1<<freeLabels[j];int v2=z;for(int i=0;i<(1<<np);i++){U allow=0,mandatory=0;for(int x=0;x<(1<<nf);x++){int X=baseP[i]|exp[x];if(A>>X&1)allow|=1u<<x;if(c.mandatoryE>>X&1)mandatory|=1u<<x;}int lo=INF;for(U F:fam[nf])if(!(F&~allow)&&!(mandatory&~F)){int z0=0;for(U m=F;m;m&=m-1)z0+=co[baseP[i]|exp[sb(m)]];lo=min(lo,z0);}assert(lo<INF);v2+=lo;}
 if(v2>=0){r.mn=min(r.mn,v2);return;}++r.full;
 // Enumerate all actual root extension families; refine child conflict capacity after fixing it.
 int lo=INF;U worstE=0;
 en(c.mandatoryE,A&~c.mandatoryE,[&](U E){++r.Efam;int p=ph;for(U m=E;m;m&=m-1)p+=c.coefE[sb(m)];if(p<0){cerr<<"unexpected negative phi "<<p<<"\n";exit(2);}U C2=C;for(U m=C;m;m&=m-1){int x=sb(m);bool ok=true;for(U t=E;t;t&=t-1)if(!(H>>(x&sb(t))&1)){ok=false;break;}if(!ok)C2&=~(m&-m);}int l=exactlower(c,H,C2);int bnd=scale*p+k*min(l,0);if(bnd<lo){lo=bnd;worstE=E;}});
 if(lo<r.mn){r.mn=lo;r.wh=H;r.we=worstE;}if(lo<0)r.fail++;
}
void visit(const Case&c,U H,U rem,Result&r){++r.nodes;if(crude(c,H)>=0)return;if(!rem){verify(c,H,r);return;}int x=last(rem);U bit=1u<<x;rem^=bit;if(H&bit){visit(c,H,rem,r);return;}visit(c,H,rem,r);U next=H|bit;for(U m=H;m;m&=m-1)next|=1u<<(x&sb(m));visit(c,next,rem,r);}
int main(){for(int j=0;j<=4;j++)en(0,(1u<<(1<<j))-1,[&](U F){fam[j].push_back(F);});for(auto [q1,q2]:vector<pair<int,int>>{{1,1},{1,2},{1,3},{2,2},{1,4},{2,3},{1,5},{1,6}}){Result R;int states=0;for(int s1=0;s1<=q1;s1++)for(int s2=0;s2<=q2;s2++){int t=s1+s2;if(t<1||t>5)continue;for(int u1=0;u1<2;u1++)for(int u2=0;u2<2;u2++){if(t+u1+u2>5)continue;for(int add=0;add<3;add++){if((add==0&&u1)||(add==1&&u2))continue;Case c=build(q1,q2,s1,s2,u1,u2,add);Result r;++states;visit(c,c.mandatory,c.allowed&~c.mandatory,r);R.nodes+=r.nodes;R.baselines+=r.baselines;R.refines+=r.refines;R.full+=r.full;R.Efam+=r.Efam;R.mn=min(R.mn,r.mn);R.fail+=r.fail;if(r.fail)cout<<"FAIL q="<<q1<<","<<q2<<" s="<<s1<<","<<s2<<" u="<<u1<<","<<u2<<" add="<<add<<" fails="<<r.fail<<" min="<<r.mn<<" H="<<r.wh<<" E="<<r.we<<"\n";}}}cout<<"q="<<q1<<","<<q2<<" states="<<states<<" nodes="<<R.nodes<<" baselines="<<R.baselines<<" refined="<<R.refines<<" full="<<R.full<<" Efam="<<R.Efam<<" min="<<R.mn<<" fails="<<R.fail<<"\n";assert(R.fail==0&&R.mn>=0);}}
