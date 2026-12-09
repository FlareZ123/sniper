// Full independent rank-two dependency verifier for seven 4-spaces in F_q^11.
// Reads q then 28 rows of length 11, digits 0..9,a..v.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;using U=uint8_t;using R=array<U,26>;using V=array<U,11>;
int p,e,q;vector<int> f;U A[64][64],M[64][64],N[64],I[64];
vector<int> digits(int x){vector<int>a(e);for(int&v:a){v=x%p;x/=p;}return a;}
int encode(const vector<int>&a){int x=0;for(int j=e-1;j>=0;j--)x=x*p+a[j];return x;}
void field(int Q){q=Q;p=q;e=1;f={0};fill(I,I+64,0);if(q==4){p=2;e=2;f={1,1};}if(q==8){p=2;e=3;f={1,1,0};}if(q==9){p=3;e=2;f={1,0};}if(q==16){p=2;e=4;f={1,1,0,0};}if(q==25){p=5;e=2;f={2,0};}if(q==27){p=3;e=3;f={2,2,0};}
 for(int x=0;x<q;x++)for(int y=0;y<q;y++){auto a=digits(x),b=digits(y),c=a;for(int j=0;j<e;j++)c[j]=(a[j]+b[j])%p;A[x][y]=encode(c);vector<int>d(2*e-1);for(int i=0;i<e;i++)for(int j=0;j<e;j++)d[i+j]=(d[i+j]+a[i]*b[j])%p;for(int i=2*e-2;i>=e;i--)for(int j=0;j<e;j++)d[i-e+j]=(d[i-e+j]+p*p-d[i]*f[j])%p;d.resize(e);M[x][y]=encode(d);if(!A[x][y])N[x]=y;if(M[x][y]==1)I[x]=y;}
 for(int x=1;x<q;x++)assert(I[x]);}
template<size_t C> int rankmat(array<U,C>*a,int nr,int nc,vector<int>*piv=nullptr){int r=0;for(int j=0;j<nc&&r<nr;j++){int z=r;while(z<nr&&!a[z][j])z++;if(z==nr)continue;swap(a[r],a[z]);int inv=I[a[r][j]];if(piv)piv->push_back(j);for(int i=r+1;i<nr;i++)if(a[i][j]){int k=N[M[a[i][j]][inv]];a[i][j]=0;for(int l=j+1;l<nc;l++)a[i][l]=A[a[i][l]][M[k][a[r][l]]];}r++;}return r;}
vector<R> nullspace(vector<R>a,int c){vector<int>piv;int r=rankmat(a.data(),a.size(),c,&piv);vector<R>b;int mask=0;for(int j:piv)mask|=1<<j;for(int j=0;j<c;j++)if(!(mask>>j&1)){R x{};x[j]=1;for(int i=r-1;i>=0;i--){int k=piv[i],z=0;for(int l=k+1;l<c;l++)z=A[z][M[a[i][l]][x[l]]];x[k]=M[N[z]][I[a[i][k]]];}b.push_back(x);}return b;}
void verify(istream&in,int Q){field(Q);array<V,28>h;string s;for(auto&r:h){in>>s;assert(s.size()==11);for(int j=0;j<11;j++){int x=s[j]<='9'?s[j]-'0':s[j]-'a'+10;assert(x>=0&&x<q);r[j]=x;}}
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){V a[8];for(int l=0;l<4;l++)a[l]=h[4*i+l],a[l+4]=h[4*j+l];assert(rankmat(a,8,11)==8);}V u[4];copy(h.begin()+24,h.end(),u);assert(rankmat(u,4,11)==4);
 vector<R> hm(11);for(int j=0;j<24;j++)for(int i=0;i<11;i++)hm[i][j]=h[j][i];auto G=nullspace(hm,24);assert(G.size()==13);int d=G.size();
 vector<array<U,4>> lines;for(int i=0;i<4;i++){int n=1;for(int j=i+1;j<4;j++)n*=q;for(int x=0;x<n;x++){array<U,4>b{};b[i]=1;int z=x;for(int j=i+1;j<4;j++){b[j]=z%q;z/=q;}lines.push_back(b);}}
 long long colorings=0,pairs=0,selections=0;int maxnull=0;array<int,6>c{},cnt{},beta{};
 auto image=[&](int i,const array<U,4>&b){V v{};for(int j=0;j<4;j++)if(b[j])for(int l=0;l<11;l++)v[l]=A[v[l]][M[b[j]][h[4*i+j][l]]];return v;};
 auto testpair=[&](const R&z){R x{},y{};for(int i=0;i<d;i++)for(int j=0;j<24;j++){x[j]=A[x[j]][M[z[i]][G[i][j]]];y[j]=A[y[j]][M[z[d+i]][G[i][j]]];}int j=0;while(j<24&&!x[j])j++;if(j==24)return;int a=M[y[j]][I[x[j]]];bool dependent=true;for(int l=0;l<24;l++)if(y[l]!=M[a][x[l]])dependent=false;if(dependent)return;pairs++;array<V,6>v{};vector<int>zeros;for(int i=0;i<6;i++){bool nz=false;for(int j=0;j<4;j++)nz|=x[4*i+j]!=0;array<U,4>b{};for(int j=0;j<4;j++)b[j]=nz?x[4*i+j]:y[4*i+j];if(all_of(b.begin(),b.end(),[](U z){return z==0;}))zeros.push_back(i);else v[i]=image(i,b);}
 function<void(int)>rec=[&](int i){if(i==(int)zeros.size()){V a[10];copy(v.begin(),v.end(),a);copy(h.begin()+24,h.end(),a+6);assert(rankmat(a,10,11)==8);selections++;return;}for(auto&b:lines){v[zeros[i]]=image(zeros[i],b);rec(i+1);}};rec(0);};
 function<void(int,int)> part=[&](int i,int n){if(i==6){if(n<2||n>q+1)return;beta[2]=1;function<void(int,uint64_t)>assign=[&](int j,uint64_t used){if(j>=n){vector<R> a(24);for(int l=0;l<24;l++){int z=c[l/4];for(int h=0;h<d;h++){a[l][h]=z==1?0:G[h][l];a[l][d+h]=z==0?0:z==1?G[h][l]:M[beta[z]][G[h][l]];}}auto K=nullspace(a,2*d);maxnull=max(maxnull,(int)K.size());colorings++;for(int j=0;j<(int)K.size();j++){uint64_t total=1;for(int l=j+1;l<(int)K.size();l++)total*=q;for(uint64_t a=0;a<total;a++){R z=K[j];uint64_t x=a;for(int l=j+1;l<(int)K.size();l++){int b=x%q;x/=q;if(b)for(int m=0;m<2*d;m++)z[m]=A[z[m]][M[b][K[l][m]]];}testpair(z);}}return;}for(int x=2;x<q;x++)if(!(used>>x&1)){beta[j]=x;assign(j+1,used|(1ULL<<x));}};assign(3,0);return;}for(int z=0;z<=n&&z<q+1;z++)if(cnt[z]<3){c[i]=z;cnt[z]++;part(i+1,max(n,z+1));cnt[z]--;}};part(0,0);cout<<"q="<<q<<" colorings="<<colorings<<" max_nullity="<<maxnull<<" independent_projective_pairs="<<pairs<<" rank8_selections="<<selections<<" PASS\n";
}

int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);assert(in);int Q,count=0;while(in>>Q){verify(in,Q);count++;}assert(count==16);}
