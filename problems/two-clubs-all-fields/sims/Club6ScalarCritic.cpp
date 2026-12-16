#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using Mask=uint32_t;
// GF(q), q prime, q=4 with z^2=z+1, or q=25 with z^2=2 over GF(5).
struct Field {
  int q,p; int add[32][32]{},mul[32][32]{},inv[32]{},neg[32]{},pw[32][7]{};
  Field(int Q):q(Q),p(Q==25?5:Q==4?2:Q){
    for(int a=0;a<q;++a)for(int b=0;b<q;++b){
      if(q==4){int x=a&1,y=a>>1,u=b&1,v=b>>1;add[a][b]=a^b;mul[a][b]=((x*u+y*v)&1)+2*((x*v+y*u+y*v)&1);}
      else if(q!=25){add[a][b]=(a+b)%p;mul[a][b]=a*b%p;}
      else {int x=a%5,y=a/5,u=b%5,v=b/5;add[a][b]=(x+u)%5+5*((y+v)%5);mul[a][b]=(x*u+2*y*v)%5+5*((x*v+y*u)%5);}
    }
    for(int a=0;a<q;++a){int ni=0,ii=0;for(int b=0;b<q;++b){if(add[a][b]==0)neg[a]=b,++ni;if(mul[a][b]==1)inv[a]=b,++ii;}assert(ni==1);assert(ii==(a!=0));pw[a][0]=1;for(int k=1;k<=6;++k)pw[a][k]=mul[pw[a][k-1]][a];}
  }
  int sub(int a,int b)const{return add[a][neg[b]];}
  int from(int n)const{return (n%p+p)%p;}
};
int binom(int n,int k){if(k<0||k>n)return 0;int x=1;for(int i=1;i<=k;++i)x=x*(n-i+1)/i;return x;}
struct Pair {int a,b, invdet3; array<int,7> c{};};
void check(int q){
  Field f(q); const Mask ALL=(Mask(1)<<q)-1; const int half=f.inv[2];
  // Value masks for (2 B v - A/v - C/2), v != 0.
  static Mask masks[32][32][32];
  for(int A=0;A<q;++A)for(int B=0;B<q;++B)for(int C=0;C<q;++C){Mask m=0;for(int v=1;v<q;++v){int z=f.sub(f.sub(f.mul[f.mul[2][B]][v],f.mul[A][f.inv[v]]),f.mul[C][half]);m|=Mask(1)<<z;}masks[A][B][C]=m;}
  // All ordered distinct projective points: finite a=(1,a), infinity=(0,1).
  vector<Pair> pairs;for(int a=0;a<=q;++a)for(int b=0;b<=q;++b)if(a!=b){
    int a0=a==q?0:1,a1=a==q?1:a,b0=b==q?0:1,b1=b==q?1:b;
    int det=f.sub(f.mul[a0][b1],f.mul[a1][b0]);assert(det);Pair pair{a,b,f.inv[f.pw[det][3]],{}};
    for(int i=0;i<=6;++i)for(int j=0;j<=6-i;++j){int k=3-j;if(k<0||k>i)continue; // s^3 t^3 in (s a0+t b0)^(6-i)(s a1+t b1)^i
      int z=f.from(binom(6-i,j)*binom(i,k));z=f.mul[z][f.pw[a0][j]];z=f.mul[z][f.pw[b0][6-i-j]];z=f.mul[z][f.pw[a1][k]];z=f.mul[z][f.pw[b1][i-k]];pair.c[i]=f.add[pair.c[i]][z];}
    pairs.push_back(pair);
  }
  uint64_t total=0,root=0,covered=0,extra=0,uncovered=0;
  int base[32],C[32],val[33],p[7]={0,0,0,0,0,0,1};val[q]=1;
  for(p[4]=0;p[4]<q;++p[4])for(p[3]=0;p[3]<q;++p[3]){
    for(int a=0;a<q;++a)C[a]=f.add[p[3]][f.add[f.mul[f.mul[f.from(4)][p[4]]][a]][f.mul[f.from(20)][f.pw[a][3]]]];
    for(p[2]=0;p[2]<q;++p[2])for(p[1]=0;p[1]<q;++p[1]){
      for(int a=0;a<q;++a){int z=f.pw[a][6];for(int i=1;i<=4;++i)z=f.add[z][f.mul[p[i]][f.pw[a][i]]];base[a]=z;}
      for(p[0]=1;p[0]<q;++p[0]){++total;Mask seen=0;bool reducible=false;
        for(int a=0;a<q;++a){val[a]=f.add[base[a]][p[0]];if(!val[a]){reducible=true;break;}seen|=masks[val[a]][1][C[a]];if(seen==ALL)break;}
        if(reducible){++root;continue;}if(seen==ALL){++covered;continue;}
        // The entire translation loop ran; all val[] known and nonzero.
        for(const auto &pair:pairs){int c=0;for(int i=0;i<=6;++i)c=f.add[c][f.mul[p[i]][pair.c[i]]];Mask m=masks[val[pair.a]][val[pair.b]][c];
          for(int z=0;z<q;++z)if((m>>z)&1)seen|=Mask(1)<<f.mul[z][pair.invdet3];
          if(seen==ALL)break;}
        if(seen==ALL){++extra;continue;}++uncovered;
        if(uncovered<=10){printf("uncovered q=%d P=",q);for(int i=0;i<=6;++i)printf("%d,",p[i]);printf(" missing=");for(int k=0;k<q;++k)if(!((seen>>k)&1))printf("%d,",k);puts("");}
      }
    }
  }
  printf("q=%d total=%llu root=%llu translation=%llu extra=%llu uncovered=%llu\n",q,(unsigned long long)total,(unsigned long long)root,(unsigned long long)covered,(unsigned long long)extra,(unsigned long long)uncovered);fflush(stdout);assert(total==root+covered+extra+uncovered);
  assert(uncovered==0);
}
// Independent reduced census for q=4,5,7: enumerate all 7 moments,
// exact rank <= 2, then project onto every monic sextic (not just irreducible).
int rank4(const Field &f, int a[4][4]){
  int r=0;
  for(int j=0;j<4;++j){int k=r;while(k<4&&!a[k][j])++k;if(k==4)continue;
    for(int i=j;i<4;++i)swap(a[k][i],a[r][i]);
    int inv=f.inv[a[r][j]];
    for(int k2=r+1;k2<4;++k2){int m=f.mul[a[k2][j]][inv];for(int i=j;i<4;++i)a[k2][i]=f.sub(a[k2][i],f.mul[m][a[r][i]]);}
    if(++r>2)return r;
  }
  return r;
}
void decode(int code,int q,int n,int *h){for(int i=0;i<n;++i){h[i]=code%q;code/=q;}assert(!code);}
void small(int q){
  Field f(q);int q6=1;for(int i=0;i<6;++i)q6*=q;int q7=q6*q;Mask ALL=(Mask(1)<<q)-1;
  for(int d=0;d<q;++d){ // d=0 means scalar H=I (only odd characteristic)
    if(d==0&&f.p==2)continue;
    int A[4][4]{};
    if(d==0){A[1][2]=f.from(2);A[2][1]=1;A[3][0]=f.from(3);}
    else{A[1][0]=1;A[1][2]=d;A[2][0]=f.neg[1];A[2][1]=d;A[3][0]=f.add[f.add[d][d]][1];A[3][1]=f.neg[d];A[3][2]=f.mul[d][d];}
    vector<array<int,7>> S;
    for(int code=0;code<q7;++code){array<int,7> h{};decode(code,q,7,h.data());int B[4][4];for(int i=0;i<4;++i)for(int j=0;j<4;++j)B[i][j]=f.add[A[i][j]][h[i+j]];if(rank4(f,B)<=2)S.push_back(h);}
    int uncovered=0;for(int code=0;code<q6;++code){int p[6];decode(code,q,6,p);Mask seen=0;for(const auto &h:S){int z=h[6];for(int i=0;i<6;++i)z=f.add[z][f.mul[p[i]][h[i]]];seen|=Mask(1)<<z;if(seen==ALL)break;}if(seen!=ALL){++uncovered;}}
    printf("small q=%d delta=%d momentpoints=%zu monic=%d uncovered=%d\n",q,d,S.size(),q6,uncovered);fflush(stdout);assert(!uncovered);
  }
}
int main(int argc,char **argv){for(int i=1;i<argc;++i){int q=atoi(argv[i]);if(q==4||q==5||q==7)small(q);else{assert(q==11||q==13||q==17||q==19||q==23||q==25||q==29);check(q);}}}
