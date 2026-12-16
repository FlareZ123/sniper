#include <bits/stdc++.h>
using namespace std;using Vec=array<int,10>;using Mask=uint32_t;
constexpr int P=4099; // prime > 2 times Hadamard bound 2^10
vector<Vec> V;
struct Flat{array<uint8_t,10> basis{};bool sat=false;bool star=false;Mask apices=0;};
int inv[P];
int norm(int x,int p){x%=p;return x<0?x+p:x;}
int inverse(int a,int p){int b=p-2,res=1;while(b){if(b&1)res=res*a%p;a=a*a%p;b>>=1;}return res;}
int rankmod(const array<uint8_t,10>&ids,int r,int p){array<Vec,10> B{};bool use[10]{};int rank=0;for(int z=0;z<r;z++){auto a=V[ids[z]];for(int k=0;k<10;k++){a[k]=norm(a[k],p);if(!a[k])continue;if(!use[k]){int t=inverse(a[k],p);for(int j=k;j<10;j++)a[j]=norm(a[j]*t,p);B[k]=a;use[k]=true;rank++;break;}int c=a[k];for(int j=k;j<10;j++)a[j]=norm(a[j]-c*B[k][j],p);}}return rank;}
// Bareiss minor using mod-P pivot positions; nonzero by rank equivalence.
int minor_det(const array<uint8_t,10>& ids,int r){array<Vec,10>B{};bool used[10]{};for(int i=0;i<r;i++){auto a=V[ids[i]];for(int k=0;k<10;k++)if(a[k]){if(!used[k]){int t=inv[a[k]];for(int j=k;j<10;j++)a[j]=a[j]*t%P;B[k]=a;used[k]=true;break;}int c=a[k];for(int j=k;j<10;j++)a[j]=norm(a[j]-c*B[k][j],P);}}
 int cols[10],n=0;for(int k=0;k<10;k++)if(used[k])cols[n++]=k;assert(n==r);long long a[10][10]{};for(int i=0;i<r;i++)for(int j=0;j<r;j++)a[i][j]=V[ids[i]][cols[j]];long long last=1;
 for(int k=0;k<r-1;k++){if(!a[k][k]){int i=k+1;while(i<r&&!a[i][k])i++;assert(i<r);for(int j=k;j<r;j++)swap(a[k][j],a[i][j]);}long long p=a[k][k];for(int i=k+1;i<r;i++)for(int j=k+1;j<r;j++){auto z=p*a[i][j]-a[i][k]*a[k][j];assert(z%last==0);a[i][j]=z/last;}for(int i=k+1;i<r;i++)a[i][k]=0;last=p;}
 int d=abs(a[r-1][r-1]);assert(d>=1&&d< P);return d;}
bool sat(const array<uint8_t,10>& ids,int r){int d=minor_det(ids,r);if(d==1)return true;for(int p=2;p*p<=d;p++){if(d%p)continue;if(rankmod(ids,r,p)<r)return false;while(d%p==0)d/=p;}return d==1||rankmod(ids,r,d)==r;}
int main(){for(int a=1;a<P;a++)inv[a]=inverse(a,P);array<int,4> p{0,1,2,3};do{Vec a{};a[9]=1;for(int i=0;i<3;i++)if(p[i]<3)a[3*i+p[i]]=1;V.push_back(a);}while(next_permutation(p.begin(),p.end()));unordered_map<Mask,Flat> cur,next;Flat f;f.sat=true;f.star=true;cur[0]=f;
 for(int r=0;r<=10;r++){long long satcount=0,starcount=0;map<int,int> sizes,unsizes;for(auto&[m,f]:cur){sizes[__builtin_popcount(m)]++;if(f.sat)satcount++;else unsizes[__builtin_popcount(m)]++;if(f.star)starcount++;}cout<<"rank "<<r<<" flats "<<cur.size()<<" sat "<<satcount<<" unsat "<<cur.size()-satcount<<" star "<<starcount<<" nonstar "<<cur.size()-starcount<<" sizes";for(auto[k,v]:sizes)cout<<" "<<k<<":"<<v;cout<<" unsizes";for(auto[k,v]:unsizes)cout<<" "<<k<<":"<<v;cout<<endl;for(auto&[m,f]:cur)if(!f.star){cout<<"NONSTAR "<<r<<" mask "<<m<<" basis";for(int i=0;i<r;i++)cout<<" "<<int(f.basis[i]);cout<<endl;}
 if(r==10)break;next.clear();next.reserve(cur.size()*3+1);
 for(auto&[m,f]:cur){array<Vec,10>B{};bool used[10]{};int scale=1;for(int i=0;i<r;i++){auto a=V[f.basis[i]];for(int k=0;k<10;k++)if(a[k]){if(!used[k]){scale=scale*a[k]%P;int t=inv[a[k]];for(int j=k;j<10;j++)a[j]=a[j]*t%P;B[k]=a;used[k]=true;break;}int c=a[k];for(int j=k;j<10;j++)a[j]=norm(a[j]-c*B[k][j],P);}}
 // quotient residuals; proportional iff same rank-one extension
 array<Vec,24> R{},raw{};for(int i=0;i<24;i++){auto a=V[i];for(int k=0;k<10;k++)if(used[k]&&a[k]){int c=a[k];for(int j=k;j<10;j++)a[j]=norm(a[j]-c*B[k][j],P);}int k=0;while(k<10&&!a[k])k++;assert((k==10)==bool(m&(1u<<i)));raw[i]=a;if(k<10){int t=inv[a[k]];for(int j=k;j<10;j++)a[j]=a[j]*t%P;}R[i]=a;}
 Mask left=((1u<<24)-1)^m;while(left){int i=__builtin_ctz(left);Mask group=0;for(Mask rem=left;rem;rem&=rem-1){int j=__builtin_ctz(rem);if(R[i]==R[j])group|=1u<<j;}left^=group;Mask child=m|group;auto it=next.find(child);if(it==next.end()){Flat g=f;g.basis[r]=i;g.sat=false;g.star=false;g.apices=child;it=next.emplace(child,g).first;}
 int col=0;while(!raw[i][col])col++;int gcdh=0,sign=0;bool facet=true;array<int,24> hs{};for(Mask rem=group;rem;rem&=rem-1){int j=__builtin_ctz(rem);int h=scale*raw[j][col]%P;if(h>P/2)h-=P;assert(h&&abs(h)<=1024);hs[j]=abs(h);gcdh=gcd(gcdh,abs(h));int s=h>0?1:-1;if(sign&&sign!=s)facet=false;sign=s;}if(facet){for(Mask rem=group;rem;rem&=rem-1){int j=__builtin_ctz(rem);if(!f.star||hs[j]>gcdh)it->second.apices&=~(1u<<j);}}
 if(it->second.sat||!f.sat)continue;
 for(Mask rem=group;rem;rem&=rem-1){int j=__builtin_ctz(rem);auto ids=f.basis;ids[r]=j;if(sat(ids,r+1)){it->second.basis=ids;it->second.sat=true;break;}}
 }
 }
 for(auto&[m,f]:next)f.star=f.sat&&f.apices;cur.swap(next);
 }
}
