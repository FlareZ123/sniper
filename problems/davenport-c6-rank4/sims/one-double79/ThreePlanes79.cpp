// Cross-only and two-row G4 necessary tests for three physical rank-two
// rows. Their local 2D frames are independent; no ambient embedding is used.
#define BASIS_PAIRS_NO_MAIN
#include "BasisPairs79.cpp"
using V2=array<int,2>;using R2=array<V2,4>;
struct PlaneRow{R2 v;array<int,4> codes;};
vector<PlaneRow> rows;
V2 dec2(int i){return {i%5,i/5};}
int enc2(V2 v){return v[0]+5*v[1];}
bool prop2(V2 a,V2 b){return f(a[0]*b[1]-a[1]*b[0])==0;}
bool valid2(R2 r){int eq=0;for(auto a:r)if(!enc2(a))return false;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){if(r[i]==r[j])++eq;else if(prop2(r[i],r[j]))return false;}return eq<=1;}
void prep_rows(){for(int q:{1,2})for(int a=1;a<25;a++)for(int b=1;b<(q==1?25:2);b++){R2 R=q==1?R2{V2{1,0},V2{0,1},dec2(a),dec2(b)}:R2{V2{1,0},V2{1,0},V2{0,1},dec2(a)};if(!valid2(R))continue;Lin<4> L;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){Lin<4>::R r{};for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int z=0;z<2;z++)r[x+y+z]=f(r[x+y+z]+R[i][x]*R[j][y]*R[k][z]);r[4]=1;L.add(r);}if(!L.ok)continue;PlaneRow P;P.v=R;for(int i=0;i<4;i++)P.codes[i]=enc2(R[i]);rows.push_back(P);}}
R5 cross2(V2 a,V2 b,V2 c,int rhs){R5 r;for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int k=0;k<2;k++)r.put(4*i+2*j+k,a[i]*b[j]*c[k]%5);r.put(8,rhs);return r;}
// Special short bitplane elimination with RHS at bit n.
template<int N>struct Small{array<array<R5,5>,N> p{};uint64_t used=0;int rank=0;bool add(R5 r){while(r.nz()){int i=__builtin_ctzll(r.nz());if(i==N)return false;assert(i<N);int k=r.get(i);if((used>>i)&1)r=add5(r,p[i][5-k]);else{R5 t=scale5(r,inv[k]);used|=1ull<<i;++rank;for(int m=1;m<5;m++)p[i][m]=scale5(t,m);return true;}}return true;}};
R5 cz[25][25][25];R5 cz0[25][25][25];
int cross_pass(const PlaneRow&A,const PlaneRow&B,const PlaneRow&C){Small<8>L;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(!L.add(cz[A.codes[i]][B.codes[j]][C.codes[i^j]]))return -1;for(int j=0;j<4;j++)for(int k=0;k<4;k++){R5 r;for(int s=0;s<4;s++)r=add5(r,cz0[A.codes[s]][B.codes[j^s]][C.codes[k^s]]);r.put(8,2);if(!L.add(r))return -2;}return L.rank;}
R5 pair2(V2 a,V2 b,V2 c,int off){R5 r;for(int k=0;k<2;k++){r.put(off+k,a[0]*b[0]*c[k]%5);r.put(off+2+k,(a[0]*b[1]+a[1]*b[0])*c[k]%5);r.put(off+4+k,a[1]*b[1]*c[k]%5);}return r;}
int four_pass(const PlaneRow&A,const PlaneRow&B,const PlaneRow&C){Small<12>L;for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){auto[i,j]=pairidx(d,s);auto[ii,jj]=pairidx(d,1^s^bit(d,k));R5 r=bor(pair2(A.v[i],A.v[j],C.v[k],0),pair2(B.v[ii],B.v[jj],C.v[k^d],6));r.put(12,1);if(!L.add(r))return -1;}return L.rank;}
int main(int argc,char**argv){init();prep_rows();cerr<<"row types "<<rows.size()<<"\n";for(int a=1;a<25;a++)for(int b=1;b<25;b++)for(int c=1;c<25;c++){cz[a][b][c]=cross2(dec2(a),dec2(b),dec2(c),1);cz0[a][b][c]=cross2(dec2(a),dec2(b),dec2(c),0);}int lo=argc>1?stoi(argv[1]):0,hi=argc>2?stoi(argv[2]):rows.size();assert(0<=lo&&lo<=hi&&hi<=(int)rows.size());uint64_t trials=0,g2=0,g3=0,g4=0;map<int,uint64_t> ranks;for(int a=lo;a<hi;a++)for(int b=a;b<(int)rows.size();b++)for(int c=b;c<(int)rows.size();c++){++trials;auto A=rows[a],B=rows[b],C=rows[c];int r=cross_pass(A,B,C);if(r==-1)continue;++g2;if(r<0)continue;++g3;if(four_pass(A,B,C)<0||four_pass(A,C,B)<0||four_pass(B,C,A)<0)continue;++g4;++ranks[r];cout<<a<<" "<<b<<" "<<c<<" rank "<<r;for(auto X:{A,B,C}){cout<<" row";for(int x:X.codes)cout<<" "<<x;}cout<<"\n";}cerr<<"range "<<lo<<":"<<hi<<" triples "<<trials<<" G2 "<<g2<<" G3 "<<g3<<" G4 "<<g4<<" ranks";for(auto[r,n]:ranks)cerr<<" "<<r<<":"<<n;cerr<<"\n";return 0;}
