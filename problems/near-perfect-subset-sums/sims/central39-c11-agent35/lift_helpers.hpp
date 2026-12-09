#include <fstream>
#include <bitset>
using U=uint32_t;
constexpr U MASK=(1u<<22)-1, EVEN=0x155555, ODD=0x2aaaaa;
U bits(const vector<int>&v,int k){U a=0;for(int i=0;i<v.size();i++)if(v[i]>>k&1)a|=1u<<i;return a;}
struct Basis{array<U,32> a{};int rank=0;U red(U x){for(int i=31;i>=0;i--)if((x>>i&1)&&a[i])x^=a[i];return x;}bool add(U x){x=red(x);if(!x)return false;a[31-__builtin_clz(x)]=x;rank++;return true;}vector<U> vec(){vector<U>b;for(U x:a)if(x)b.push_back(x);return b;}};
struct Aff{bool ok;U x;vector<U>z;};
Aff gf2(vector<pair<U,bool>>a,int n){int k=0,m=a.size();vector<int>p;for(int j=0;j<n;j++){int i=k;while(i<m&&!(a[i].first>>j&1))i++;if(i==m)continue;swap(a[k],a[i]);for(int l=0;l<m;l++)if(l!=k&&(a[l].first>>j&1)){a[l].first^=a[k].first;a[l].second^=a[k].second;}p.push_back(j);k++;}for(int i=k;i<m;i++)if(a[i].second)return {false,0,{}};U x=0,pm=0;for(int i=0;i<k;i++){pm|=1u<<p[i];if(a[i].second)x|=1u<<p[i];}vector<U>z;for(int j=0;j<n;j++)if(!(pm>>j&1)){U w=1u<<j;for(int i=0;i<k;i++)if(a[i].first>>j&1)w|=1u<<p[i];z.push_back(w);}return {true,x,z};}
vector<U> spans(const vector<U>&z){vector<U>a{0};for(U b:z){size_t t=a.size();for(int i=0;i<t;i++)a.push_back(a[i]^b);}return a;}
int pc(U x){return __builtin_popcount(x);}
vector<int> inds(U x){vector<int>v;while(x){v.push_back(__builtin_ctz(x));x&=x-1;}return v;}
U rot(U a,int i){int x=i&~1;U b=((a<<x)|(a>>(22-x)))&MASK;if(i%2)b=((b&EVEN)<<1)|((b&ODD)>>1);return b;}
vector<int> shift(const vector<int>&a,int i){vector<int>b(Q);for(int y=0;y<Q;y++)b[add(y,i)]=(y%2&&i%2)?-a[y]:a[y];return b;}
using DP=vector<vector<int>>;using BitDP=array<U,R+1>;
DP build(const array<int,Q>&n,int q=16){DP f(R+1,vector<int>(Q));f[0][0]=1;int t=0;for(int i=0;i<Q;i++)for(int j=0;j<n[i];j++){t++;for(int s=min(t,R);s>0;s--){auto v=shift(f[s-1],i);for(int y=0;y<Q;y++)f[s][y]=(f[s][y]+v[y])&(q-1);}}return f;}
DP divf(const DP&f,int i,int q=16){DP a(R+1,vector<int>(Q));a[0]=f[0];for(int s=1;s<=R;s++){auto v=shift(a[s-1],i);for(int y=0;y<Q;y++)a[s][y]=(f[s][y]-v[y])&(q-1);}return a;}
BitDP pack(const DP&f){BitDP a{};for(int i=0;i<=R;i++)a[i]=bits(f[i],0);return a;}
BitDP divb(const BitDP&f,int i){BitDP a;a[0]=f[0];for(int s=1;s<=R;s++)a[s]=f[s]^rot(a[s-1],i);return a;}
U coeff3(const BitDP&pair,int i,int j,int k){U a=pair[0];for(int s=1;s<=R-3;s++)a=pair[s]^rot(a,k);return rot(rot(rot(a,i),j),k);}
