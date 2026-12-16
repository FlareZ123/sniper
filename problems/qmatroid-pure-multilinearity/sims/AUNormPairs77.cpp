// Exact enumeration of graph-type anisotropic cubic norm-difference subspaces.
// g++ -O3 -std=c++17 AUNormPairs77.cpp -o normpairs; ./normpairs [q ...]
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
struct Field {
  int p, d, N, q;
  vector<int> mod, pw;
  vector<uint16_t> add, mul;
  Field(int pp,int dd,int qq,vector<int> mm):p(pp),d(dd),q(qq),mod(mm) {
    pw={1}; for(int i=1;i<=d;i++) pw.push_back(pw.back()*p); N=pw[d]; assert(N==q*q*q);
    add.resize(N*N); mul.resize(N*N);
    for(int a=0;a<N;a++) for(int b=0;b<N;b++) {
      int v=0; for(int i=0;i<d;i++) v+=((a/pw[i]+b/pw[i])%p)*pw[i]; add[a*N+b]=v;
      int z[24]={}; for(int i=0;i<d;i++) for(int j=0;j<d;j++) z[i+j]=(z[i+j]+(a/pw[i]%p)*(b/pw[j]%p))%p;
      for(int i=2*d-2;i>=d;i--) for(int j=0;j<d;j++) z[i-d+j]=(z[i-d+j]+z[i]*mod[j])%p;
      v=0; for(int i=0;i<d;i++) v+=z[i]*pw[i]; mul[a*N+b]=v;
    }
    for(int a=1;a<N;a++) assert(pow(a,N-1)==1);
  }
  int A(int a,int b)const{return add[a*N+b];}
  int M(int a,int b)const{return mul[a*N+b];}
  int pow(int a,int n)const{int r=1;while(n){if(n&1)r=M(r,a);a=M(a,a);n>>=1;}return r;}
  int neg(int a)const{return M(p-1,a);}
  int sub(int a,int b)const{return A(a,neg(b));}
};
Field makefield(int q){
  if(q==2)return Field(2,3,2,{1,1,0}); // x^3=x+1
  if(q==3)return Field(3,3,3,{1,1,0}); // x^3=x+1
  if(q==4)return Field(2,6,4,{1,1,0,0,0,0}); // x^6=x+1
  if(q==5)return Field(5,3,5,{4,4,0}); // x^3=-x-1
  if(q==7)return Field(7,3,7,{6,6,0}); // x^3=-x-1
  assert(false);return Field(2,3,2,{1,1,0});
}
void run(int q){
  auto F=makefield(q); int N=F.N, m=q*q+q+1;
  vector<int> base, norm(N), frob(N), frob2(N), rep;
  for(int x=0;x<N;x++){frob[x]=F.pow(x,q);frob2[x]=F.pow(x,q*q);norm[x]=F.pow(x,m);if(frob[x]==x)base.push_back(x);}
  assert((int)base.size()==q);
  vector<bool> seen(N); for(int x=1;x<N;x++)if(!seen[x]){rep.push_back(x);for(int y:base)if(y)seen[F.M(x,y)]=true;}
  assert((int)rep.size()==m);
  vector<int> tab0(N*m),tab1(N*m),tab2(N*m);
  for(int a=0;a<N;a++)for(int j=0;j<m;j++){
    int x=rep[j];tab0[a*m+j]=F.M(a,x);tab1[a*m+j]=F.M(a,frob[x]);tab2[a*m+j]=F.M(a,frob2[x]);
  }
  array<uint64_t,4> count{};
  for(int a=0;a<N;a++)for(int b=0;b<N;b++){
    vector<int> ab(m);for(int j=0;j<m;j++)ab[j]=F.A(tab0[a*m+j],tab1[b*m+j]);
    for(int c=0;c<N;c++){
      int zeros=0,j=0;
      for(;j<m;j++){
        int y=F.A(ab[j],tab2[c*m+j]);if(norm[y]==norm[rep[j]])break;zeros+=y==0;
      }
      if(j==m){int rank=zeros==0?3:zeros==1?2:zeros==q+1?1:zeros==m?0:-1;assert(rank>=0);count[rank]++;}
    }
  }
  int roots=0,singular=0,allowed=0;
  for(int k:base)if(k&&k!=1)for(int n:base)if(n&&F.M(k,n)!=1&&F.M(F.M(k,k),n)!=1){
    ++allowed;
    int a=F.M(k,n),b=F.M(k,a);
    int D=F.sub(F.A(F.A(F.M(a,a),F.M(a,F.M(b,b))),b),F.M(3%F.p,F.M(a,b)));
    if(!D){
      ++singular;int r=F.M(F.sub(1,a),F.pow(F.sub(b,1),N-2));
      assert(r&&r!=F.neg(1)&&F.A(F.A(F.M(r,r),r),1));
      assert(a==F.neg(F.M(r,F.A(r,1))));
      assert(F.M(b,r)==F.M(F.A(r,1),F.A(r,1)));
    }
  }
  for(int r:base)if(r&&!F.A(F.A(F.M(r,r),r),1))++roots;
  int S=q-2-roots;assert(allowed==(q-2)*(q-3));assert(singular==S);
  uint64_t rank2=uint64_t(m)*m*S,rank3=3ULL*m*(q-2)+uint64_t(m)*m*(allowed-2*S);
  assert(count[0]==1&&count[1]==0&&count[2]==rank2&&count[3]==rank3);
  uint64_t total=2+3ULL*m*(q-2)+uint64_t(m)*m*allowed;
  assert(total==count[0]+count[1]+count[2]+count[3]+rank2+1);
  cout<<"q="<<q<<" maps="<<uint64_t(N)*N*N<<" rank0="<<count[0]<<" rank1="<<count[1]<<" rank2="<<count[2]<<" rank3="<<count[3]<<" totalW="<<total<<" singular-pairs="<<S<<" PASS\n";
}
int main(int argc,char**argv){if(argc==1){for(int q:{2,3,4,5,7})run(q);}else for(int i=1;i<argc;i++)run(stoi(argv[i]));}
