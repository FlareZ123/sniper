// Exact checker for a constructed rank-eight determinant-kernel candidate.
// Field: K=GF(4^9)=GF(2^9)[zeta], zeta^2+zeta+1=0.
// r is the class of X in GF(2)[X]/(X^9+X^4+1).
#include <bits/stdc++.h>
using namespace std;
using u32=uint32_t; using u64=uint64_t;
static uint16_t mt[512][512];
static inline int mulA(int a,int b){
  int z=0;for(int i=0;i<9;i++)if((b>>i)&1)z^=a<<i;
  for(int i=16;i>=9;i--)if((z>>i)&1)z^=(1<<i)^(1<<(i-5))^(1<<(i-9));
  return z&511;
}
struct K{int a,b;};struct V{K x,y;};
static inline K add(K x,K y){return{x.a^y.a,x.b^y.b};}
static inline K mul(K x,K y){
  int ac=mt[x.a][y.a],bd=mt[x.b][y.b],ad=mt[x.a][y.b],bc=mt[x.b][y.a];
  return{ac^bd,ad^bc^bd};
}
static inline K f4mul(int c,K x){
  int c0=c&1,c1=(c>>1)&1;
  if(!c1)return c0?x:K{0,0};
  K wx={x.b,x.a^x.b};return c0?add(x,wx):wx;
}
static inline K sq(K x){return mul(x,x);}
static inline K frob4(K x){return sq(sq(x));}
static inline K powK(K x,int n){K z{1,0};while(n){if(n&1)z=mul(z,x);x=sq(x);n>>=1;}return z;}
static inline K invK(K x){return powK(x,262142);}
static inline int f4mulscalar(int a,int b){
  static const int t[4][4]={{0,0,0,0},{0,1,2,3},{0,2,3,1},{0,3,1,2}};return t[a][b];
}
static inline V vadd(V a,V b){return{add(a.x,b.x),add(a.y,b.y)};}
static inline V vsmul(int c,V a){return{f4mul(c,a.x),f4mul(c,a.y)};}
static inline V vmulr(K r,V a){return{mul(r,a.x),mul(r,a.y)};}
static inline K det(V a,V b){return add(mul(a.x,b.y),mul(a.y,b.x));}
static inline u32 packK(K x){u32 z=0;for(int i=0;i<9;i++){int d=((x.a>>i)&1)|(((x.b>>i)&1)<<1);z|=(u32)d<<(2*i);}return z;}
static inline u64 packV(V x){return(u64)packK(x.x)|((u64)packK(x.y)<<18);}
static inline u32 scaleK(u32 x,int c){u32 z=0;for(int i=0;i<9;i++){int d=(x>>(2*i))&3;z|=(u32)f4mulscalar(d,c)<<(2*i);}return z;}
static inline u64 scaleV(u64 x,int c){u64 z=0;for(int i=0;i<18;i++){int d=(x>>(2*i))&3;z|=(u64)f4mulscalar(d,c)<<(2*i);}return z;}
static int rankK(vector<u32> rows){
 int r=0;for(int j=0;j<9;j++){int p=-1;for(int i=r;i<(int)rows.size();i++)if((rows[i]>>(2*j))&3){p=i;break;}if(p<0)continue;swap(rows[r],rows[p]);int c=(rows[r]>>(2*j))&3,iv=(c==1?1:(c==2?3:2));rows[r]=scaleK(rows[r],iv);for(int i=0;i<(int)rows.size();i++)if(i!=r){int d=(rows[i]>>(2*j))&3;if(d)rows[i]^=scaleK(rows[r],d);}r++;if(r==9)break;}return r;
}
static int rankV(vector<u64> rows){
 int r=0;for(int j=0;j<18;j++){int p=-1;for(int i=r;i<(int)rows.size();i++)if((rows[i]>>(2*j))&3){p=i;break;}if(p<0)continue;swap(rows[r],rows[p]);int c=(rows[r]>>(2*j))&3,iv=(c==1?1:(c==2?3:2));rows[r]=scaleV(rows[r],iv);for(int i=0;i<(int)rows.size();i++)if(i!=r){int d=(rows[i]>>(2*j))&3;if(d)rows[i]^=scaleV(rows[r],d);}r++;if(r==18)break;}return r;
}
static vector<V> nullspace(vector<array<int,18>> mat){
 int rows=mat.size(),r=0;vector<int>piv;
 for(int j=0;j<18;j++){int p=-1;for(int i=r;i<rows;i++)if(mat[i][j]){p=i;break;}if(p<0)continue;swap(mat[r],mat[p]);int c=mat[r][j],iv=(c==1?1:(c==2?3:2));for(int k=0;k<18;k++)mat[r][k]=f4mulscalar(mat[r][k],iv);for(int i=0;i<rows;i++)if(i!=r){int d=mat[i][j];if(d)for(int k=0;k<18;k++)mat[i][k]^=f4mulscalar(d,mat[r][k]);}piv.push_back(j);r++;if(r==rows)break;}
 vector<int>free;for(int j=0;j<18;j++)if(find(piv.begin(),piv.end(),j)==piv.end())free.push_back(j);vector<V>basis;
 for(int f:free){array<int,18>x{};x[f]=1;for(int i=0;i<r;i++)x[piv[i]]=mat[i][f];K xx{0,0},yy{0,0};for(int i=0;i<9;i++){xx=add(xx,f4mul(x[i],K{1<<i,0}));yy=add(yy,f4mul(x[i+9],K{1<<i,0}));}basis.push_back({xx,yy});}return basis;
}
static vector<array<int,5>> directions5(){
 vector<array<int,5>>d;for(int code=1;code<1024;code++){int t=code;array<int,5>c{};for(int i=0;i<5;i++){c[i]=t&3;t>>=2;}int k=0;while(k<5&&c[k]==0)k++;if(k<5&&c[k]==1)d.push_back(c);}return d;
}
static bool scattered3(const vector<V>&A){
 set<int>pts;for(int code=1;code<64;code++){int t=code,c[3];for(int i=0;i<3;i++){c[i]=t&3;t>>=2;}int k=0;while(k<3&&c[k]==0)k++;if(k==3||c[k]!=1)continue;V z{{0,0},{0,0}};for(int i=0;i<3;i++)z=vadd(z,vsmul(c[i],A[i]));int key;if(z.x.a==0&&z.x.b==0)key=262144;else{K q=mul(z.y,invK(z.x));key=q.a+512*q.b;}if(!pts.insert(key).second)return false;}return pts.size()==21;
}
static K traceK(K x){K z{0,0},t=x;for(int i=0;i<9;i++){z=add(z,t);t=frob4(t);}return z;}
static void printK(K x){for(int i=0;i<9;i++)cout<<(((x.a>>i)&1)+2*((x.b>>i)&1));}
int main(){
 for(int a=0;a<512;a++)for(int b=0;b<512;b++)mt[a][b]=mulA(a,b);
 K r{2,0},zeta{0,1};K one{1,0};
 if(add(add(mul(zeta,zeta),zeta),one).a||add(add(mul(zeta,zeta),zeta),one).b){cout<<"bad F4 generator\\n";return 3;}
 K r2=mul(r,r),r4=mul(r2,r2),r6=mul(r4,r2),r8=mul(r4,r4),r10=mul(r8,r2),r12=mul(r10,r2);
 if(add(add(powK(r,9),r4),one).a||add(add(powK(r,9),r4),one).b){cout<<"bad defining polynomial\\n";return 4;}
 vector<u32> powers;K q{1,0};for(int i=0;i<9;i++){powers.push_back(packK(q));q=mul(q,r);}
 if(rankK(powers)!=9){cout<<"r does not have degree nine over F4\\n";return 5;}
 if(traceK(zeta).a!=0||traceK(zeta).b!=1){cout<<"bad trace normalization\\n";return 6;}
 K A0=add(add(K{1,0},r6),mul(zeta,r12));
 K B0=add(add(mul(zeta,r2),r4),mul(zeta,r10));
 if(A0.a==0&&A0.b==0){cout<<"A0=0; invalid field model\n";return 2;}
 K c=r8,b=mul(mul(B0,invK(A0)),c),a=add(mul(r6,b),mul(r4,c));
 vector<V>S={V{{1,0},{0,0}},V{r2,a},V{r4,b},V{r6,c},V{{0,0},{1,0}}};
 K p12=det(S[0],S[1]),p13=det(S[0],S[2]),p14=det(S[0],S[3]),p15=det(S[0],S[4]);
 K p23=det(S[1],S[2]),p24=det(S[1],S[3]),p25=det(S[1],S[4]);
 K p34=det(S[2],S[3]),p35=det(S[2],S[4]),p45=det(S[3],S[4]);
 cout<<"r="<<r.a+512*r.b<<" zeta="<<zeta.a+512*zeta.b<<"\n";
 cout<<"a="<<a.a+512*a.b<<" b="<<b.a+512*b.b<<" c="<<c.a+512*c.b<<"\n";
 cout<<"relations: p12+p34="<<(add(p12,p34).a+512*add(p12,p34).b)
     <<" p13+zeta*p24+p34="<<add(add(p13,mul(zeta,p24)),p34).a+512*add(add(p13,mul(zeta,p24)),p34).b<<"\n";
 vector<K> vals={p12,p13,p14,p15,p23,p24,p25,p34,p35,p45};
 cout<<"minor coordinates over F4 basis (1,r,...,r^8), order 12,13,14,15,23,24,25,34,35,45:\\n";
 for(K q:vals){printK(q);cout<<"\\n";}
 vector<u32> minors;for(K q:vals)minors.push_back(packK(q));
 int rankPhi=rankK(minors);
 vector<u64> sr;for(auto v:S){sr.push_back(packV(v));sr.push_back(packV(vmulr(r,v)));sr.push_back(packV(vmulr(r2,v)));}
 int rankTriple=rankV(sr);
 cout<<"rank(phi)="<<rankPhi<<" rank(S+rS+r2S)="<<rankTriple<<"\n";
 vector<u64> srows;for(auto v:S)srows.push_back(packV(v));cout<<"dim(S)="<<rankV(srows)<<"\n";
 if(rankPhi==8)cout<<"kernel dimension 2; the two displayed independent relations force kernel=<omega0,omega1>.\n";
 else cout<<"kernel dimension="<<(10-rankPhi)<<"; rank-eight construction not confirmed.\n";
 if(rankTriple==15){
  vector<array<int,18>>mat;
  for(auto v:sr){array<int,18>row{};for(int j=0;j<18;j++){V e0{{0,0},{0,0}};if(j<9)e0.x=K{1<<j,0};else e0.y=K{1<<(j-9),0};row[j]=traceK(add(mul(v.x,e0.y),mul(v.y,e0.x))).a+2*traceK(add(mul(v.x,e0.y),mul(v.y,e0.x))).b;}mat.push_back(row);}
  vector<V>A=nullspace(mat);vector<u64>ar;for(auto v:A){ar.push_back(packV(v));ar.push_back(packV(vmulr(r,v)));ar.push_back(packV(vmulr(r2,v)));}
  cout<<"dim(A)="<<A.size()<<" rank(A+rA+r2A)="<<rankV(ar)<<" A_scattered="<<(A.size()==3&&scattered3(A))<<"\n";
 } else cout<<"dual A not dimension 3; skip dual test\n";
 int badT=0,badSplit=0;auto dirs=directions5();
 for(auto co:dirs){V u{{0,0},{0,0}};for(int i=0;i<5;i++)u=vadd(u,vsmul(co[i],S[i]));vector<u32>t;for(auto v:S)t.push_back(packK(det(u,v)));if(rankK(t)!=4){badT++;continue;}for(auto v:S)t.push_back(packK(mul(r,det(u,v))));if(rankK(t)!=8)badSplit++;}
 cout<<"directions="<<dirs.size()<<" bad_dimT="<<badT<<" bad_T_plus_rT="<<badSplit<<"\n";
}
