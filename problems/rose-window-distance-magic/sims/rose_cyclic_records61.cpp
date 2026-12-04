// Exact q=23 cyclic track obstruction for parity-bearing balanced outer components.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int q=23,P=101;using A=array<int,q>;
const int vplus[3][4]={{2,4,6,8},{2,3,8,9},{0,5,8,13}};
const int vminus[3][4]={{0,1,9,10},{0,4,7,11},{4,6,7,9}};
const int w[3]={-31,-14,38};const int primes[3]={461,47,47},roots[3]={262,7,3};
int mod(int x,int p){x%=p;return x<0?x+p:x;}
int powmod(int x,int n,int p){int a=1;for(;n;n>>=1,x=x*x%p)if(n&1)a=a*x%p;return a;}
A V[3];array<A,q> inv[3];A contribution[3][3][q];
void init(){for(int t=0;t<3;t++){for(int x:vplus[t])V[t][x]++;for(int x:vminus[t])V[t][x]--;}
 for(int e=0;e<3;e++){int mat[q][2*q]{};for(int i=0;i<q;i++){for(int j=0;j<q;j++)mat[i][j]=(i==q-1)?1:mod(V[e][mod(i-j,q)],P);mat[i][q+i]=1;}
 for(int i=0;i<q;i++){int j=i;while(j<q&&!mat[j][i])j++;assert(j<q);for(int k=0;k<2*q;k++)swap(mat[i][k],mat[j][k]);int z=powmod(mat[i][i],P-2,P);for(int k=0;k<2*q;k++)mat[i][k]=mat[i][k]*z%P;for(j=0;j<q;j++)if(j!=i){z=mat[j][i];for(int k=0;k<2*q;k++)mat[j][k]=mod(mat[j][k]-z*mat[i][k],P);}}
 for(int i=0;i<q;i++)for(int j=0;j<q;j++){assert(mat[i][j]==(i==j));inv[e][i][j]=mat[i][q+j];}
 for(int i=0;i<q;i++)for(int j=0;j<q;j++){int z=0;for(int k=0;k<q;k++)z+=inv[e][i][k]*(k==q-1?1:V[e][mod(k-j,q)]);assert(mod(z,P)==(i==j));}
 for(int t=0;t<3;t++)for(int a=0;a<q;a++)for(int i=0;i<q;i++){int z=0;for(int j=0;j<q-1;j++)z-=inv[e][i][j]*V[t][mod(j-a,q)];contribution[e][t][a][i]=mod(z,P);}
 }}
uint64_t choose(int n,int k){uint64_t x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
uint64_t weight(int a,int b){return choose(q+a-1,a)*choose(q+b-1,b);}
struct Word{uint64_t code;int x,y;};
struct Setup{int p,r,ri,t,plus,minus;bool fix;int ev[q][2];};
void enumerate(const Setup&s,int j,int lo,uint64_t code,int x,int y,vector<Word>&out){int n=s.plus+s.minus;if(j==n){out.push_back({code,x,y});return;}if(j==s.plus)lo=0;int hi=q-1;if(s.fix&&j==0)hi=0;int sign=j<s.plus?1:-1;for(int a=lo;a<=hi;a++)enumerate(s,j+1,a,code|(uint64_t(a)<<(5*j)),mod(x+sign*s.ev[a][0],s.p),mod(y+sign*s.ev[a][1],s.p),out);}
Setup setup(int e,int t,int plus,int minus,bool fix){Setup s{};s.p=primes[e];s.r=roots[e];s.ri=powmod(s.r,s.p-2,s.p);assert(powmod(s.r,q,s.p)==1&&s.r!=1);s.t=t;s.plus=plus;s.minus=minus;s.fix=fix;assert(plus+minus<=12);for(int z=0;z<2;z++){int r=z?s.ri:s.r,val=0,el=0;for(int j=0;j<q;j++){val+=V[t][j]*powmod(r,j,s.p);el+=V[e][j]*powmod(r,j,s.p);}assert(mod(el,s.p)==0);for(int a=0;a<q;a++)s.ev[a][z]=mod(val*powmod(r,a,s.p),s.p);}return s;}
void decode(const Setup&s,uint64_t code,A&dest){for(int j=0;j<s.plus+s.minus;j++)dest[(code>>(5*j))&31]+=j<s.plus?1:-1;}
uint64_t cases=0,words=0,matches=0,hits=0;
bool check(array<int,3> l,array<int,3> extra){array<int,3> pos,neg;for(int t=0;t<3;t++){pos[t]=max(l[t],0)+extra[t];neg[t]=max(-l[t],0)+extra[t];}int e=0;for(int t=1;t<3;t++)if(weight(pos[t],neg[t])>weight(pos[e],neg[e]))e=t;int i=(e+1)%3,j=(e+2)%3;if(pos[i]+neg[i]==0)swap(i,j);if(weight(pos[i],neg[i])<weight(pos[j],neg[j]))swap(i,j);assert(pos[i]+neg[i]>0);auto si=setup(e,i,pos[i],neg[i],true),sj=setup(e,j,pos[j],neg[j],false);vector<Word> wi,wj;enumerate(si,0,0,0,0,0,wi);enumerate(sj,0,0,0,0,0,wj);int p=si.p;vector<vector<uint64_t>> bucket(p*p);for(auto a:wj)bucket[a.x*p+a.y].push_back(a.code);uint64_t nc=0,nh=0;
 for(auto a:wi){auto&buc=bucket[mod(-a.x,p)*p+mod(-a.y,p)];if(buc.empty())continue;A base{};for(int k=0;k<q;k++){int z=inv[e][k][q-1]*l[e];for(int m=0;m<si.plus+si.minus;m++)z+=(m<si.plus?1:-1)*contribution[e][i][(a.code>>(5*m))&31][k];base[k]=mod(z,P);}for(uint64_t b:buc){nc++;A h{};int pp=0,nn=0;bool ok=true;for(int k=0;k<q;k++){int z=base[k];for(int m=0;m<sj.plus+sj.minus;m++)z+=(m<sj.plus?1:-1)*contribution[e][j][(b>>(5*m))&31][k];z=mod(z,P);if(z>P/2)z-=P;if(z>0)pp+=z;else nn-=z;if(pp>pos[e]||nn>neg[e]){ok=false;break;}h[k]=z;}if(!ok)continue;A h0{},h1{};decode(si,a.code,h0);decode(sj,b,h1);for(int k=0;k<q;k++){int z=0;for(int m=0;m<q;m++)z+=V[i][mod(k-m,q)]*h0[m]+V[j][mod(k-m,q)]*h1[m]+V[e][mod(k-m,q)]*h[m];if(z){ok=false;break;}}if(ok){nh++;vector<array<int,3>> rec;for(int z=0;z<si.plus+si.minus;z++)rec.push_back({i,int((a.code>>(5*z))&31),z<si.plus?1:-1});for(int z=0;z<sj.plus+sj.minus;z++)rec.push_back({j,int((b>>(5*z))&31),z<sj.plus?1:-1});for(int z=0;z<q;z++)for(int k=0;k<abs(h[z]);k++)rec.push_back({e,z,h[z]>0?1:-1});int missing=pos[e]-pp;assert(missing==neg[e]-nn);cout<<"RECORD "<<e<<","<<missing;for(auto rr:rec)cout<<" "<<rr[0]<<","<<rr[1]<<","<<rr[2];cout<<"\n";if(nh==1){cout<<"CYCLIC HIT l="<<l[0]<<","<<l[1]<<","<<l[2]<<" extra="<<extra[0]<<","<<extra[1]<<","<<extra[2]<<" eliminated="<<e<<"\n";for(auto aa:{h0,h1,h}){for(int z:aa)cout<<z<<",";cout<<"\n";}}}}}
 cases++;words+=wi.size()+wj.size();matches+=nc;hits+=nh;cout<<"CASE l="<<l[0]<<","<<l[1]<<","<<l[2]<<" e="<<extra[0]<<","<<extra[1]<<","<<extra[2]<<" eliminated="<<e<<" words="<<wi.size()+wj.size()<<" matches="<<nc<<" hits="<<nh<<endl;return nh!=0;}
int main(int argc,char**argv){int T=argc>1?atoi(argv[1]):22;assert(T>=19&&T<=25);init();int L=T-3;assert(3*q*q>38*T);for(int x=-L;x<=L;x++)if(x%2)for(int y=-(L-abs(x));y<=L-abs(x);y++){int z=-q*q-w[0]*x-w[1]*y;if(z%w[2])continue;z/=w[2];int m=abs(x)+abs(y)+abs(z);if(m>L)continue;int r=(L-m)/2;for(int a=0;a<=r;a++)for(int b=0;b<=r-a;b++)check({x,y,z},{a,b,r-a-b});}cout<<"DONE T="<<T<<" cases="<<cases<<" words="<<words<<" matches="<<matches<<" hits="<<hits<<endl;}
