#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using I=__int128_t; using L=long long;
constexpr int Q=4096,ZMAX=3796,D=48;
constexpr L W=1LL<<28,T=1LL<<18,U=4*T*T;
L plo[Q+1][D+1],phi[Q+1][D+1];
struct Term{int mask,k,c;};
struct Core{int id,p;vector<vector<int>>aut;vector<Term>terms;vector<int>words;};
struct M{L lo,hi,E,V,Zlo,Zhi;};
L ceildiv(I a,I b){assert(a>=0&&b>0);return L((a+b-1)/b);}
M moment(const L* h,int d,int z){L s=0,S=0,m=0,n=0,A=0,K=0;for(int j=0;j<=d;j++){
 L u=h[j]*plo[z][j],v=h[j]*phi[z][j];s+=u;S+=v;m+=u*j;n+=v*j;A+=v*j*j;K+=v*j*(j+1);
 }assert(s>0);L lo=L(I(T)*m/S),hi=ceildiv(I(T)*n,s),v=ceildiv(I(T)*A,s)*T-lo*lo,e=ceildiv(I(T)*K,s)*T-lo*lo;assert(0<=lo&&lo<=hi&&hi<50*T&&0<=v&&0<=e);return {lo,hi,e,v,s,S};}
struct Node{int a,b,l,r;array<L,23>C;};vector<Node> tree;
M cm[23][Q+1];
int build(int a,int b){int ix=tree.size();Node N{a,b,-1,-1,{}};N.C.fill(-(1LL<<60));for(int ell=7;ell<=22;ell++){auto x=cm[ell][a],y=cm[ell][b];L del=y.hi-x.lo;L C=4*max(x.E,y.E)+del*del-U*(ell-2);N.C[ell]=max(N.C[ell-1],C);}tree.push_back(N);if(b-a>1){int m=(a+b)/2;int l=build(a,m),r=build(m,b);tree[ix].l=l;tree[ix].r=r;}return ix;}
L nodes=0,tangents=0,monotone=0,rankpasses=0,fail=0,tests=0;int deepest=0,amin=18,cap=31,lofirst=1,hifirst=100,losecond=1,hisecond=100;
L cmax(int d,int a,const Node&N){int Lmax=min(22,52-d-a);assert(Lmax>=7);return N.C[Lmax];}
bool first(int d,int a,const Node&N,M x,M y,L C){
 I ds=I(y.hi-x.lo)*(y.hi-x.lo),e=4*I(max(x.E,y.E))+ds,v=4*I(max(x.V,y.V))+ds;
 I alpha=I(a-1)*T-y.hi,m=alpha>=-T/2?alpha*(alpha+T):-I(T)*T/4;
 L K=phi[N.b][a-1];assert(K<W);
 return (e-I(U)*(d+a)+C)*(W-K)+I(K)*max(I(0),v-4*m)<0;
}
bool tangent(const L*h,int d,int a,const Node&N,M x,M y,L C,L shift){
 I delta=I(shift)*T/4;I s=a-1,suf=I(1)<<120,sum=0;
 for(int j=d;j>=0;j--){I t=I(j+s)*T-delta;I dist=max({I(0),x.lo-t,t-y.hi});I g=4*dist*dist+I(U)*(j-d-1)+C;I f=g*(g>=0?plo[N.a][j]:phi[N.b][j]);suf=min(suf,f);sum+=suf*h[j];}
 I ds=I(y.hi-x.lo)*(y.hi-x.lo),e=4*I(max(x.E,y.E))+ds;
 I ex=e+4*delta*delta-I(U)*(d+a)+C;
 I left=ex*(ex>=0?y.Zhi:x.Zlo)*W;
 I right=sum*(sum>=0?plo[N.a][a-1]:phi[N.b][a-1]);return left<right;
}
bool interval(const L*h,int d,int a0,int ix,M x,M y,int dep){++nodes;deepest=max(deepest,dep);const auto&N=tree[ix];int amax=min(22,45-d); // root class <=22: >=23 impossible by long-class theorem even if split at common edge
 if(a0>amax)return true;
 L C=cmax(d,a0,N);if(C<=0){++rankpasses;return true;}
 if(first(d,a0,N,x,y,C)){++monotone;return true;}
 if(N.b-N.a<=64){
  int a=a0;for(;a<=amax;a++){
   C=cmax(d,a,N);if(C<=0){++rankpasses;return true;}
   if(first(d,a,N,x,y,C)){++monotone;return true;}
   bool ok=false;for(int sh:{0,-8,-16,-24,-32,-40,-48,-4,-12,-20,-28,-36,-44,-2,-6,-10,-14,-18,-22,-26,-30})if(tangent(h,d,a,N,x,y,C,sh)){ok=true;++tangents;break;}
   if(!ok)break;
  }if(a>amax)return true;a0=a;
 }
 if(N.l<0)return false;
 M m=moment(h,d,tree[N.l].b);return interval(h,d,a0,N.l,x,m,dep+1)&&interval(h,d,a0,N.r,m,y,dep+1);
}
bool canonical(const Core& C,const int*l,int f){for(auto&a:C.aut){for(int i=0;i<f;i++){int j=a[i];if(j>=f)break;if(l[i]<l[j])break;if(l[i]>l[j])return false;}}return true;}
void run(const Core&C,int*l,int pos,int M,L&orbits,L&simple){if(pos==C.p){++orbits;for(int x:C.words){if(__builtin_popcount(unsigned(x))>=3)continue;int s=0;while(x){int j=__builtin_ctz(unsigned(x));s+=l[j];x&=x-1;}if(s<3)return;}
 ++simple;++tests;int d=M-4;L h[50]={};int S[512];S[0]=0;for(int x=1;x<(1<<C.p);x++)S[x]=S[x&(x-1)]+l[__builtin_ctz(unsigned(x))];for(auto t:C.terms){int j=S[t.mask]-t.k;assert(j>=0&&j<=M);h[j]+=t.c;}
 for(int i=0;i<4;i++)for(int j=1;j<=M;j++)h[j]+=h[j-1];assert(h[0]==1);L mass=0;for(int j=0;j<=M;j++){assert(h[j]>=0);if(j>=d)assert(h[j]==0);mass+=h[j];}assert(mass<=L(M)*(M-1)*(M-2)*(M-3)/24);
 if(!interval(h,d,amin,0,moment(h,d,0),moment(h,d,ZMAX),0)){++fail;{cerr<<"FAIL "<<C.id<<" M="<<M<<":";for(int i=0;i<C.p;i++)cerr<<' '<<l[i];cerr<<" h:";for(int j=0;j<=d;j++)cerr<<' '<<h[j];cerr<<'\n';}}return;}
 for(int x=pos==0?lofirst:pos==1?losecond:1;M+x+C.p-pos-1<=cap&&(pos!=0||x<=hifirst)&&(pos!=1||x<=hisecond);x++){l[pos]=x;if(canonical(C,l,pos+1))run(C,l,pos+1,M+x,orbits,simple);}}
int main(int argc,char**argv){assert(argc>=3);amin=stoi(argv[2]);cap=49-amin;assert(8<=amin&&amin<=22&&cap<=41);
 for(int z=0;z<=Q;z++){plo[z][0]=phi[z][0]=W;for(int j=1;j<=D;j++){plo[z][j]=plo[z][j-1]*z/Q;phi[z][j]=(phi[z][j-1]*z+Q-1)/Q;}}
 L h[50];fill(h,h+50,1);for(int ell=7;ell<=22;ell++)for(int z=0;z<=ZMAX;z++)cm[ell][z]=moment(h,ell-2,z);build(0,ZMAX);
 ifstream in(argv[1]);int r,n;in>>r>>n;assert(r==4);vector<Core>cs;
 for(int i=0;i<n;i++){Core C;int A,R,B,u;in>>C.id>>C.p>>A>>R>>B;for(int j=0;j<C.p;j++)in>>u;C.aut.resize(A,vector<int>(C.p));for(auto&a:C.aut)for(int&x:a)in>>x;C.terms.resize(R);for(auto&t:C.terms)in>>t.mask>>t.k>>t.c;C.words.resize(B);for(int&x:C.words)in>>x;cs.push_back(C);}
 int first=argc>3?stoi(argv[3]):0,last=argc>4?stoi(argv[4]):n;if(argc>5)lofirst=stoi(argv[5]);if(argc>6)hifirst=stoi(argv[6]);if(argc>7)losecond=stoi(argv[7]);if(argc>8)hisecond=stoi(argv[8]);
 for(int i=first;i<last;i++){int l[12];L o=0,s=0,b=fail;run(cs[i],l,0,0,o,s);cout<<"core "<<i<<" p "<<cs[i].p<<" orbits "<<o<<" simple "<<s<<" failed "<<fail-b<<endl;}
 cout<<"TOTAL "<<tests<<" failed "<<fail<<" nodes "<<nodes<<" monotone "<<monotone<<" tangent "<<tangents<<" rank "<<rankpasses<<" depth "<<deepest<<endl;return fail!=0;}
