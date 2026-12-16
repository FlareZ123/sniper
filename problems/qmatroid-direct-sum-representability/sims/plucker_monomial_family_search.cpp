// Exact search in one restricted Pluecker normal form for q=4,m=9.
// This searches b,c in GF(4^3) and GF(2^9) only; it is NOT exhaustive
// over all 4D r-splitting spaces or all rank-nine determinant kernels.
#include <bits/stdc++.h>
using namespace std;
using u32=uint32_t; using u64=uint64_t;
static uint16_t mt[512][512];
static inline int mulA_slow(int a,int b){
  int z=0;
  for(int i=0;i<9;i++) if((b>>i)&1) z^=a<<i;
  for(int i=16;i>=9;i--) if((z>>i)&1) z^=(1<<i)^(1<<(i-5))^(1<<(i-9));
  return z&511;
}
struct K{int a,b;};
struct V{K x,y;};
static inline K add(K x,K y){return{x.a^y.a,x.b^y.b};}
static inline K mul(K x,K y){
  int ac=mt[x.a][y.a],bd=mt[x.b][y.b],ad=mt[x.a][y.b],bc=mt[x.b][y.a];
  return{ac^bd,ad^bc^bd};
}
static inline K f4mul(int c,K x){
  int c0=c&1,c1=(c>>1)&1;
  if(!c1) return c0?x:K{0,0};
  K wx={x.b,x.a^x.b};
  return c0?add(x,wx):wx;
}
static inline K sq(K x){return mul(x,x);}
static inline K frob4(K x){return sq(sq(x));}
static inline K frob4pow(K x,int j){for(int i=0;i<j;i++)x=frob4(x);return x;}
static inline K powK(K x,int n){
  K z{1,0};
  while(n){if(n&1)z=mul(z,x);x=sq(x);n>>=1;}
  return z;
}
static inline K invK(K x){return powK(x,262142);}
static inline int f4mulscalar(int a,int b){
  static const int t[4][4]={{0,0,0,0},{0,1,2,3},{0,2,3,1},{0,3,1,2}};
  return t[a][b];
}
static inline K det(V a,V b){return add(mul(a.x,b.y),mul(a.y,b.x));}
static inline V vadd(V a,V b){return{add(a.x,b.x),add(a.y,b.y)};}
static inline V vsmul(int c,V a){return{f4mul(c,a.x),f4mul(c,a.y)};}
static inline V vmulr(K r,V a){return{mul(r,a.x),mul(r,a.y)};}
static inline u32 packK(K x){
  u32 z=0;
  for(int i=0;i<9;i++){
    int d=((x.a>>i)&1)|(((x.b>>i)&1)<<1);
    z|=(u32)d<<(2*i);
  }
  return z;
}
static inline u64 packV(V x){return (u64)packK(x.x)|((u64)packK(x.y)<<18);}
static inline u32 scaleK(u32 x,int c){
  u32 z=0;
  for(int i=0;i<9;i++){int d=(x>>(2*i))&3;z|=(u32)f4mulscalar(d,c)<<(2*i);}
  return z;
}
static inline u64 scaleV(u64 x,int c){
  u64 z=0;
  for(int i=0;i<18;i++){int d=(x>>(2*i))&3;z|=(u64)f4mulscalar(d,c)<<(2*i);}
  return z;
}
static int rankK(vector<u32> rows){
  int r=0;
  for(int j=0;j<9;j++){
    int p=-1;
    for(int i=r;i<(int)rows.size();i++) if(((rows[i]>>(2*j))&3)!=0){p=i;break;}
    if(p<0)continue;
    swap(rows[r],rows[p]);
    int c=(rows[r]>>(2*j))&3,iv=(c==1?1:(c==2?3:2));
    rows[r]=scaleK(rows[r],iv);
    for(int i=0;i<(int)rows.size();i++) if(i!=r){
      int d=(rows[i]>>(2*j))&3;
      if(d) rows[i]^=scaleK(rows[r],d);
    }
    r++; if(r==9)break;
  }
  return r;
}
static int rankV(vector<u64> rows){
  int r=0;
  for(int j=0;j<18;j++){
    int p=-1;
    for(int i=r;i<(int)rows.size();i++) if(((rows[i]>>(2*j))&3)!=0){p=i;break;}
    if(p<0)continue;
    swap(rows[r],rows[p]);
    int c=(rows[r]>>(2*j))&3,iv=(c==1?1:(c==2?3:2));
    rows[r]=scaleV(rows[r],iv);
    for(int i=0;i<(int)rows.size();i++) if(i!=r){
      int d=(rows[i]>>(2*j))&3;
      if(d) rows[i]^=scaleV(rows[r],d);
    }
    r++; if(r==18)break;
  }
  return r;
}
static vector<array<int,5>> directions5(){
  vector<array<int,5>> d;
  for(int code=1;code<1024;code++){
    array<int,5> c{}; int t=code;
    for(int i=0;i<5;i++){c[i]=t&3;t>>=2;}
    int k=0;while(k<5&&c[k]==0)k++;
    if(k<5&&c[k]==1)d.push_back(c);
  }
  return d;
}
static vector<V> nullspace(vector<array<int,18>> mat){
  int rows=mat.size(),cols=18,r=0; vector<int> piv;
  for(int j=0;j<cols;j++){
    int p=-1;
    for(int i=r;i<rows;i++)if(mat[i][j]){p=i;break;}
    if(p<0)continue;
    swap(mat[r],mat[p]);
    int c=mat[r][j],iv=(c==1?1:(c==2?3:2));
    for(int k=0;k<cols;k++)mat[r][k]=f4mulscalar(mat[r][k],iv);
    for(int i=0;i<rows;i++)if(i!=r){
      int d=mat[i][j];
      if(d)for(int k=0;k<cols;k++)mat[i][k]^=f4mulscalar(d,mat[r][k]);
    }
    piv.push_back(j);r++;if(r==rows)break;
  }
  vector<int> free;
  for(int j=0;j<cols;j++)if(find(piv.begin(),piv.end(),j)==piv.end())free.push_back(j);
  vector<V> basis;
  for(int f:free){
    array<int,18>x{};x[f]=1;
    for(int i=0;i<r;i++)x[piv[i]]=mat[i][f];
    K xx{0,0},yy{0,0};
    for(int i=0;i<9;i++){
      xx=add(xx,f4mul(x[i],K{1<<i,0}));
      yy=add(yy,f4mul(x[i+9],K{1<<i,0}));
    }
    basis.push_back({xx,yy});
  }
  return basis;
}
static bool isScattered(const vector<V>&A){
  set<int> pts;
  for(int code=1;code<64;code++){
    int t=code,c[3];
    for(int i=0;i<3;i++){c[i]=t&3;t>>=2;}
    int k=0;while(k<3&&c[k]==0)k++;
    if(k==3||c[k]!=1)continue;
    V z{{0,0},{0,0}};
    for(int i=0;i<3;i++)z=vadd(z,vsmul(c[i],A[i]));
    int key;
    if(z.x.a==0&&z.x.b==0)key=262144;
    else{K ratio=mul(z.y,invK(z.x));key=ratio.a+512*ratio.b;}
    if(!pts.insert(key).second)return false;
  }
  return pts.size()==21;
}
static bool checkCandidate(K r,K b,K c,const vector<array<int,5>>&dirs,vector<V>*out=nullptr){
  K r2=mul(r,r),r4=mul(r2,r2),r6=mul(r4,r2);
  K a=add(mul(r6,b),mul(r4,c));
  K d=add(mul(r2,b),mul(r4,a));
  K e=add(mul(r2,c),mul(r6,a));
  K p[9]={{1,0},r2,r4,r6,a,b,c,d,e};
  vector<u32> pr;for(auto x:p)pr.push_back(packK(x));
  if(rankK(pr)!=9)return false;

  vector<V>S={V{{1,0},{0,0}},V{r2,a},V{r4,b},V{r6,c},V{{0,0},{1,0}}};
  vector<u64> sr;
  for(auto v:S){sr.push_back(packV(v));sr.push_back(packV(vmulr(r,v)));sr.push_back(packV(vmulr(r2,v)));}
  if(rankV(sr)!=15)return false;

  vector<array<int,18>> mat;
  for(auto v:sr){
    array<int,18> row{};
    for(int j=0;j<18;j++){
      V e0{{0,0},{0,0}};
      if(j<9)e0.x=K{1<<j,0};else e0.y=K{1<<(j-9),0};
      K q=add(mul(v.x,e0.y),mul(v.y,e0.x));
      K tr{0,0},t=q;
      for(int k=0;k<9;k++){tr=add(tr,t);t=frob4(t);}
      if(tr.a>1||tr.b>1)abort();
      row[j]=tr.a+2*tr.b;
    }
    mat.push_back(row);
  }
  vector<V>A=nullspace(mat);
  if(A.size()!=3)return false;
  vector<u64> ar;
  for(auto v:A){ar.push_back(packV(v));ar.push_back(packV(vmulr(r,v)));ar.push_back(packV(vmulr(r2,v)));}
  if(rankV(ar)!=9||!isScattered(A))return false;

  for(auto co:dirs){
    V u{{0,0},{0,0}};
    for(int i=0;i<5;i++)u=vadd(u,vsmul(co[i],S[i]));
    vector<u32> t;
    for(auto v:S)t.push_back(packK(det(u,v)));
    if(rankK(t)!=4)return false;
    vector<u32> both=t;
    for(auto v:S)both.push_back(packK(mul(r,det(u,v))));
    if(rankK(both)!=8)return false;
  }
  if(out)*out=S;
  return true;
}
int main(){
  for(int a=0;a<512;a++)for(int b=0;b<512;b++)mt[a][b]=mulA_slow(a,b);
  K r{2,0}; auto dirs=directions5();
  vector<K> gf64;
  for(int a=0;a<512;a++)for(int b=0;b<512;b++){
    K x{a,b},y=frob4pow(x,3);
    if(x.a==y.a&&x.b==y.b)gf64.push_back(x);
  }
  cerr<<"GF64 elements: "<<gf64.size()<<"\n";
  long long tested=0;
  for(K b:gf64)for(K c:gf64){
    tested++;vector<V>S;
    if(checkCandidate(r,b,c,dirs,&S)){
      cout<<"FOUND GF64 b="<<b.a+512*b.b<<" c="<<c.a+512*c.b<<"\n";
      for(auto v:S)cout<<v.x.a+512*v.x.b<<":"<<v.y.a+512*v.y.b<<" ";
      cout<<"\n";return 0;
    }
  }
  cout<<"none in GF64^2; tested="<<tested<<"\n";
  for(int bi=0;bi<512;bi++)for(int ci=0;ci<512;ci++){
    K b{bi,0},c{ci,0};tested++;vector<V>S;
    if(checkCandidate(r,b,c,dirs,&S)){
      cout<<"FOUND GF512 b="<<bi<<" c="<<ci<<"\n";
      for(auto v:S)cout<<v.x.a+512*v.x.b<<":"<<v.y.a+512*v.y.b<<" ";
      cout<<"\n";return 0;
    }
  }
  cout<<"none in GF512^2; total tested="<<tested<<"\n";
}
