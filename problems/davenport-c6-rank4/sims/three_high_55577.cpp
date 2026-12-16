// Exact CRT partial-variable cover search for (m_high)=(2,2,2).
#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <string>
#include <immintrin.h>
using namespace std;
using Mask=array<uint64_t,64>;
using Vec=array<int,4>;
using X=array<int,3>;
int pw[]={1,5,25,125,625,3125,15625};
array<unsigned char,6> digits[15625],counts[4096];
unsigned char dot[15625][4096],support[4096];
Mask baseSafe[15625][2],bp[3][2],allowed[3][15625];
vector<int> c3[220];int ncl=0;
long long tested=0,passed=0,stages[6]{},covers=0,top_pass=0;
void init(){
 for(int x=0;x<15625;x++){int z=x;for(int j=0;j<6;j++){digits[x][j]=z%5;z/=5;}}
 for(int r=0;r<4096;r++)for(int j=0;j<6;j++){counts[r][j]=(r>>(2*j))&3;if(counts[r][j])support[r]|=1<<j;}
 for(int x=0;x<15625;x++)for(int r=0;r<4096;r++){int z=0;for(int j=0;j<6;j++)z+=digits[x][j]*counts[r][j];dot[x][r]=z%5;if(z%5==2||z%5==4)baseSafe[x][0][r>>6]|=1ull<<(r&63);if(z%5==1||z%5==3)baseSafe[x][1][r>>6]|=1ull<<(r&63);}
 int dw[16];for(int w=0;w<16;w++){dw[w]=0;for(int g=0;g<12;g++)dw[w]|=(__builtin_popcount(w&(g+4))&1)<<g;}
 for(int m=0;m<4096;m++)if(__builtin_popcount(m)==3){vector<int> cl;for(int d:dw){int v=m^d;if(__builtin_popcount(v)==3)cl.push_back(v);}if(m==*min_element(cl.begin(),cl.end()))c3[ncl++]=cl;}assert(ncl==116);
}
void prep(const array<int,7>&ba,int bs[4096]){
 for(int r=0;r<4096;r++){int b=0;for(int j=0;j<6;j++)if(counts[r][j]&1)b^=ba[j+1];bs[r]=b;}
 for(int j=0;j<3;j++)for(int e=0;e<2;e++){
  Mask m{};for(int r=1;r<4096;r++){int b=bs[r]^(e?ba[0]:0);if(b>>j&1)m[r>>6]|=1ull<<(r&63);}bp[j][e]=m;
 }
}
struct Tensor{
 int t[4][4][4]{};
 Tensor(const array<Vec,7>&a){
  int F[27]={1};for(auto&v:a){int N[27]={};for(int m=0;m<27;m++){
   N[m]=(N[m]+F[m]*v[3])%5;if(m%3<2)N[m+1]=(N[m+1]+F[m]*v[0])%5;if((m/3)%3<2)N[m+3]=(N[m+3]+F[m]*v[1])%5;if(m<18)N[m+9]=(N[m+9]+F[m]*v[2])%5;
  }copy(N,N+27,F);}
  for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++){int c[4]={};for(int u:{i,j,k})c[u]++;if(c[0]<=2&&c[1]<=2&&c[2]<=2)t[i][j][k]=2*F[(2-c[0])+3*(2-c[1])+9*(2-c[2])]%5;}
 }
 int eval(const Vec&a,const Vec&b,const Vec&c)const{int s=0;for(int i=0;i<4;i++)if(a[i])for(int j=0;j<4;j++)if(b[j])for(int k=0;k<4;k++)if(c[k])s+=a[i]*b[j]*c[k]*t[i][j][k];return s%5;}
};
void search(array<int,3> hi,array<int,7> act,const string&pattern){
 int coord[16];fill(coord,coord+16,-1);int basis[4]={hi[0],hi[1],hi[2],0};for(int j=0;j<8;j++){int b=0;for(int t=0;t<3;t++)if(j>>t&1)b^=basis[t];assert(coord[b]<0);coord[b]=j;}for(int b=1;b<16;b++)if(coord[b]<0){basis[3]=b;break;}for(int j=8;j<16;j++){int b=basis[3];for(int t=0;t<3;t++)if(j>>t&1)b^=basis[t];assert(coord[b]<0);coord[b]=j;}
 array<int,7> ba;for(int i=0;i<7;i++)ba[i]=coord[act[i]];int bs[4096];prep(ba,bs);
 int known=0;for(int g:hi)known|=1<<(g-4);for(int g:act)known|=1<<(g-4);vector<vector<X>> knownclasses;for(int q=0;q<ncl;q++){bool ok=true;for(int m:c3[q])if(m&~known)ok=false;if(ok){vector<X> v;for(int m:c3[q]){X a;int j=0;for(int g=0;g<12;g++)if(m>>g&1)a[j++]=g;v.push_back(a);}knownclasses.push_back(v);}}
 for(int w=0;w<15625;w++){
  int ws[7]={1};bool canonical=true;for(int i=1;i<7;i++){ws[i]=digits[w][i-1];if(act[i]<act[0]&&ws[i])canonical=false;}if(!canonical)continue;
  // Optional hyperplane cap from A56 not used: all quotient values are allowed.
  tested++;vector<int> rs;int hist[64]={};unsigned char par[4096]{};
  for(int r=1;r<4096;r++){int r0=(5-dot[w][r])%5;if(r0>3)continue;int b=bs[r]^((r0&1)?ba[0]:0);if(b&8)continue;par[r]=r0&1;rs.push_back(r);hist[support[r]]++;}
  int cnt[64]={};for(int s=0;s<64;s++)for(int t=0;t<64;t++)if(!(t&~s))cnt[s]+=hist[t];
  // Choose dense early coordinate subsets, without omitting any assignments.
  int order[6],S=0;for(int d=0;d<6;d++){int k=-1;for(int j=0;j<6;j++)if(!(S>>j&1)&&(k<0||cnt[S|(1<<j)]>cnt[S|(1<<k)]))k=j;order[d]=k;S|=1<<k;}
  vector<X> states{{0,0,0}};vector<int> xlist{0};S=0;
  for(int d=0;d<6&&!states.empty();d++){
   int bit=1<<order[d],step=pw[order[d]];S|=bit;Mask valid[2]{};int n=0;for(int r:rs)if(!(support[r]&~S)&&(support[r]&bit)){valid[par[r]][r>>6]|=1ull<<(r&63);n++;}
   vector<int> words;for(int j=0;j<64;j++)if(valid[0][j]|valid[1][j])words.push_back(j);sort(words.begin(),words.end(),[&](int a,int b){return __builtin_popcountll(valid[0][a]|valid[1][a])>__builtin_popcountll(valid[0][b]|valid[1][b]);});
   int oldn=xlist.size();for(int k=1;k<5;k++)for(int i=0;i<oldn;i++)xlist.push_back(xlist[i]+k*step);
   vector<X> next;int maxc[3]={};uint64_t full=n==64?~0ull:(n<64?((1ull<<n)-1):0);
   Mask odd[3]{},even[3]{};for(int j=0;j<3;j++)for(int k:words){odd[j][k]=(bp[j][0][k]&valid[0][k])|(bp[j][1][k]&valid[1][k]);even[j][k]=(valid[0][k]|valid[1][k])&~odd[j][k];}
   for(int j=0;j<3;j++)for(int x:xlist){int z=0;if(n<=64){uint64_t m=0;int shift=0;for(int k:words){uint64_t mask=valid[0][k]|valid[1][k],v=(baseSafe[x][0][k]&even[j][k])|(baseSafe[x][1][k]&odd[j][k]);m|=_pext_u64(v,mask)<<shift;shift+=__builtin_popcountll(mask);}allowed[j][x][0]=m;z=__builtin_popcountll(m);}else for(int k:words){auto v=(baseSafe[x][0][k]&even[j][k])|(baseSafe[x][1][k]&odd[j][k]);allowed[j][x][k]=v;z+=__builtin_popcountll(v);}maxc[j]=max(maxc[j],z);}
   if(maxc[0]+maxc[1]+maxc[2]<n){states.clear();break;}
   for(auto&v:states)for(int a=0;a<5;a++)for(int b=0;b<5;b++){
    int x=v[0]+a*step,y=v[1]+b*step;
    if(n<=64){uint64_t missing=full&~(allowed[0][x][0]|allowed[1][y][0]);for(int c=0;c<5;c++){int z=v[2]+c*step;if((allowed[2][z][0]&missing)==missing)next.push_back({x,y,z});}}
    else{Mask missing{};for(int k:words)missing[k]=(valid[0][k]|valid[1][k])&~(allowed[0][x][k]|allowed[1][y][k]);for(int c=0;c<5;c++){int z=v[2]+c*step;bool ok=true;for(int k:words)if((allowed[2][z][k]&missing[k])!=missing[k]){ok=false;break;}if(ok)next.push_back({x,y,z});}}
   }
   stages[d]+=next.size();states.swap(next);
  }
  if(states.empty())continue;passed++;
  for(auto&v:states){covers++;array<Vec,7> av{};av[0]={0,0,0,1};for(int i=1;i<7;i++)av[i]={digits[v[0]][i-1],digits[v[1]][i-1],digits[v[2]][i-1],ws[i]};Tensor T(av);array<Vec,12> ys{};for(int j=0;j<3;j++)ys[hi[j]-4][j]=1;for(int j=0;j<7;j++)ys[act[j]-4]=av[j];bool ok=true;for(auto&cl:knownclasses){int v=0;for(auto is:cl)v+=T.eval(ys[is[0]],ys[is[1]],ys[is[2]]);if(v%5!=1){ok=false;break;}}if(!ok)continue;top_pass++;cout<<"TOP "<<pattern;for(auto&y:ys)cout<<" "<<y[0]+5*y[1]+25*y[2]+125*y[3];cout<<"\n";}
 }
}
int main(int argc,char**argv){init();ifstream in(argv[1]);string s;int patterns=0;while(in>>s){array<int,3> hi;array<int,7> act;int h=0,a=0;for(int g=0;g<12;g++){if(s[g]=='2')hi[h++]=g+4;else if(s[g]=='1')act[a++]=g+4;}assert(h==3&&a==7);for(int j=0;j<7;j++){auto b=act;swap(b[0],b[j]);search(hi,b,s);cerr<<"BASIS "<<s<<" "<<j<<" "<<tested<<" "<<covers<<" "<<top_pass<<"\n";}patterns++;cerr<<s<<" cumulative "<<tested<<" "<<covers<<" "<<top_pass<<"\n";}
 cerr<<"patterns "<<patterns<<" w "<<tested<<" passed "<<passed<<" covers "<<covers<<" top_pass "<<top_pass<<" stages ";for(auto x:stages)cerr<<x<<" ";cerr<<"\n";}
