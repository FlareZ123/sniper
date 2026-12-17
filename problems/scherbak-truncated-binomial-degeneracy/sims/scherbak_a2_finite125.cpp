// Exact finite-prime residue-class certificate for first index a=2.
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <array>
#include <vector>
using namespace std;
using Poly=vector<int>; // ascending coefficients, canonical residues
int p; vector<int> inv;
int add(int a,int b){int x=a+b;return x>=p?x-p:x;}
int sub(int a,int b){int x=a-b;return x<0?x+p:x;}
int mul(int a,int b){return int((long long)a*b%p);}
int powm(int a,int n){int z=1;for(;n;n/=2,a=mul(a,a))if(n%2)z=mul(z,a);return z;}
void setprime(int q){p=q;inv.assign(p,0);inv[1]=1;for(int a=2;a<p;a++)inv[a]=p-mul(p/a,inv[p%a]);}
void trim(Poly &a){while(!a.empty()&&a.back()==0)a.pop_back();}
Poly rem(Poly a,const Poly &b){assert(!b.empty());int il=inv[b.back()];while(a.size()>=b.size()){int k=(int)(a.size()-b.size()),f=mul(a.back(),il);for(int j=0;j<(int)b.size()-1;j++)a[k+j]=sub(a[k+j],mul(f,b[j]));a.pop_back();trim(a);}return a;}
int gcddeg(Poly a,Poly b){trim(a);trim(b);while(!b.empty()){Poly z=rem(a,b);a=move(b);b=move(z);}return (int)a.size()-1;}
int fall(int n,int r){if(n<r)return 0;int x=1;for(int j=0;j<r;j++)x=mul(x,n-j);return x;}
Poly diff(int m,int n,const vector<int>& B){Poly a(m);for(int j=0;j<m;j++)a[m-1-j]=B[j];int z=mul(B[m],inv[B[2]]);a[1]=sub(a[1],z);a[0]=sub(a[0],mul(z,n));return a;}
// Arithmetic in F_p[u]/(u^2+u+1), for the exceptional d=-1 residue.
using Pair=array<int,2>;
Pair ap(Pair x,Pair y){return {add(x[0],y[0]),add(x[1],y[1])};}
Pair sp(Pair x,Pair y){return {sub(x[0],y[0]),sub(x[1],y[1])};}
Pair sm(int k,Pair x){return {mul(k,x[0]),mul(k,x[1])};}
Pair timesu(Pair x){return {sub(0,x[1]),sub(x[0],x[1])};}
bool minusone(int b,int c){assert(p>c+1 && b%3==2 && c%3==2);Pair R{1,0},D{0,0},one{1,0},D2{},Db{};
  for(int m=1;m<=c;m++){
    R=sm(inv[m+1],ap(one,sm(m,timesu(R))));
    D=sm(inv[m+1],ap(sp(R,one),sm(m,timesu(D))));
    if(m==2)D2=D;
    if(m==b)Db=D;
  }
  Pair J=sp(sm(c-b,sp(Db,D2)),sm(b-2,sp(D,Db)));
  return gcddeg(Poly{1,1,1},Poly{J[0],J[1]})==0;
}
// Returns 0 on success; otherwise the first residue where this prime's
// bound on gcd degree is not below two. Negative returns encode residue 0.
int test(int b,int c,int prime){assert(prime>c);setprime(prime);int L=b-2,M=c-b,g=gcd(L,M);
  if(g>2){Poly C(g,0);for(int j=3;j<=c;j++){
    int weight=mul(j<=b?M:p-L,inv[j]);int k=(g-j%g)%g;C[0]=add(C[0],weight);C[k]=sub(C[k],weight);
  }if(gcddeg(Poly(g,1),C)>=2)return -1;}
  if(g>=2)for(int r=1;r<=2;r++){
    int J=sub(powm(fall(b,r),(L+M)/g),mul(powm(fall(2,r),M/g),powm(fall(c,r),L/g)));
    if(J==0)return r;
  }
  // K_2=L*M*(L+M) is automatically a unit, p>c.
  for(int r=3;r<=b;r++){
    int K=sub(mul(L,sub(fall(c,r),fall(b,r))),mul(M,fall(b,r)));
    if(K==0)return r;
  }
  // b<r<=c is automatically excluded by specialization at 0,-1.
  for(int r=c+1;r<p;r++){
    vector<int>B(c+1,1);int n=r-1;for(int j=1;j<=c;j++)B[j]=mul(mul(B[j-1],n-j+1),inv[j]);
    int deg=gcddeg(diff(b,n,B),diff(c,n,B));
    if(r==p-1 && b%3==2 && c%3==2){
      // Four multiplicities at the primitive cube roots are excluded by
      // the d=-1 lifting lemma. Allow at most one other reduced root.
      if(deg<4 || deg>5 || !minusone(b,c))return r;
    }else if(deg>=2)return r;
  }
  return 0;
}
bool isprime(int p){if(p<2)return false;for(int k=2;k*k<=p;k++)if(p%k==0)return false;return true;}
int main(int argc,char**argv){int maxb=63,maxp=1000;if(argc>1)maxb=atoi(argv[1]);if(argc>2)maxp=atoi(argv[2]);assert(maxb>=4&&maxb<=63&&maxp<=1000000000);int count=0,maxused=0,miss=0,maxtries=0;long long tries=0;
 for(int b=4;b<=maxb;b++){
  int row=0;for(int c=b+4;c<5*(b+1);c++){
   bool ok=false;int attempt=0;
   for(int q=c+1;q<=maxp;q++)if(isprime(q)){attempt++;tries++;if(test(b,c,q)==0){printf("%d,%d,%d,%d\n",b,c,q,attempt);maxused=max(maxused,q);maxtries=max(maxtries,attempt);ok=true;count++;row++;break;}}
   if(!ok){fprintf(stderr,"MISS b=%d c=%d attempts=%d\n",b,c,attempt);miss++;}
  }fprintf(stderr,"b=%d: %d closed; cumulative=%d, max prime=%d, max tries=%d\n",b,row,count,maxused,maxtries);
 }
 fprintf(stderr,"TOTAL closed=%d missed=%d prime attempts=%lld max prime=%d max tries=%d\n",count,miss,tries,maxused,maxtries);return miss?1:0;
}
