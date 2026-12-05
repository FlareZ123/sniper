// Exact finite certificate for two-output-direction completions of x^3.
// g++ -O3 -std=c++17 apn_rank2_certificate.cpp -o rank2
// Usage: rank2 n primitive_polynomial [first_orbit past_last_orbit]
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
struct Field {
  int n,N,poly; vector<int> p,l,rt,tr;
  int slow(int a,int b)const{int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&N)a^=poly;}return c;}
  Field(int n_,int poly_):n(n_),N(1<<n),poly(poly_),p(2*(N-1)),l(N,-1),rt(N,-1),tr(N){
    int a=1; for(int j=0;j<N-1;j++){assert(a&&l[a]<0);p[j]=p[j+N-1]=a;l[a]=j;a=slow(a,2);}assert(a==1);
    for(a=0;a<N;a++){int h=a^mul(a,a);if(rt[h]<0)rt[h]=a;int t=a,z=0;for(int j=0;j<n;j++){z^=t;t=mul(t,t);}assert(z==0||z==1);tr[a]=z;}
  }
  int mul(int a,int b)const{return a&&b?p[l[a]+l[b]]:0;}
  int pow(int a,int e)const{return a?p[(long long)l[a]*e%(N-1)]:0;}
  int inv(int a)const{assert(a);return p[N-1-l[a]];}
};
struct Echelon {
  int n,m,rank=0; vector<U> r,v;
  Echelon(int n_):n(n_),m((n+63)/64),r((size_t)n*m),v(m){}
  bool add(){for(int i=0;i<m;i++)while(v[i]){int k=i*64+__builtin_ctzll(v[i]);assert(k<n);auto a=r.data()+(size_t)k*m;if(!a[i]){copy(v.begin()+i,v.end(),a+i);rank++;return true;}for(int j=i;j<m;j++)v[j]^=a[j];}return false;}
  void zero(){fill(v.begin(),v.end(),0);}
  void set(int j){v[j/64]|=1ull<<(j%64);}
};
int key(int a,int b,int N){int c=a^b;if(a>b)swap(a,b);if(c<a){b=a;a=c;}else if(c<b)b=c;return a*N+b;}
int canonical(int x,int y,const Field&f){
  int ans=INT32_MAX;for(int i=0;i<f.n;i++){int A[3]={x,y,x^y};for(int j=0;j<3;j++){int u=A[j],v=A[(j+1)%3];int rep=f.p[f.l[u]%3],sc=f.mul(rep,f.inv(u));ans=min(ans,key(rep,f.mul(v,sc),f.N));}x=f.mul(x,x);y=f.mul(y,y);}return ans;
}
int stabilizer(int x,int y,const Field&f){
  int ans=0,a=x,b=y;for(int i=0;i<f.n;i++){for(int u:{x,y,x^y}){int sc=f.mul(u,f.inv(a));if(f.l[sc]%3)continue;int v=f.mul(b,sc);if(v==x||v==y||v==(x^y))ans++;}a=f.mul(a,a);b=f.mul(b,b);}return ans;
}
void wedge(int a,int b,int c,Echelon &E,const Field&f){
  E.zero();int k=0;array<int,32>x{};for(int i=0;i<f.n;i++)x[i]=((a>>i)&1)|(((b>>i)&1)<<1)|(((c>>i)&1)<<2);
  for(int i=0;i<f.n;i++)for(int j=i+1;j<f.n;j++)for(int h=j+1;h<f.n;h++,k++){int u=x[i],v=x[j],w=x[h];if(u&&v&&w&&u!=v&&u!=w&&v!=w&&(u^v^w))E.set(k);}
}
int main(int argc,char**argv){
  assert(argc>=3);int n=atoi(argv[1]);int poly=strtol(argv[2],0,0);assert(n>=4&&n<=18&&n%2==0);Field f(n,poly);int N=f.N,m=N-1,d=n*(n-1)*(n-2)/6;map<int,long long> whist;set<int>reps;vector<int> ainv(N);
  for(int a=1;a<N;a++)ainv[a]=f.inv(f.pow(a,3));
  for(int i=0;i<3;i++)for(int y=1;y<N;y++)if(y!=f.p[i])reps.insert(canonical(f.p[i],y,f));
  int lo=argc>=4?atoi(argv[3]):0,hi=argc>=5?atoi(argv[4]):reps.size();assert(lo>=0&&hi<=int(reps.size())&&lo<hi);
  cout<<"n="<<n<<" orbits="<<reps.size()<<" range=["<<lo<<","<<hi<<")"<<endl;long long all=0;int exceptional=0,index=0;
  for(int k:reps){int idx=index++;if(idx<lo||idx>=hi)continue;int x=k/N,y=k%N;int stab=stabilizer(x,y,f);assert(stab&&((m/3)*n)%stab==0);long long orb=(long long)(m/3)*n/stab;all+=orb;
    Echelon W(d),W4(d+1),A(n);int good=0,transverse=0;bool scalar4=f.pow(f.mul(y,f.inv(x)),3)==1;
    vector<unsigned char> P4(N),rad(N);int rcount=0,brank=0;int c=f.pow(f.inv(x),3);
    auto B=[&](int a,int b){return f.tr[f.mul(c,f.mul(f.pow(a,8),b)^f.mul(a,f.pow(b,8)))];};
    if(scalar4){
      Echelon E(n);for(int i=0;i<n;i++){E.zero();for(int j=0;j<n;j++)if(B(1<<i,1<<j))E.set(j);E.add();}brank=E.rank;assert(brank>=4);
      for(int a=0;a<N;a++){rad[a]=1;for(int i=0;i<n;i++)if(B(a,1<<i)){rad[a]=0;break;}rcount+=rad[a];}assert(rcount==(1<<(n-brank)));
      // Pfaffian coefficients of the divided square of the polar 2-form.
      for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int h=j+1;h<n;h++)for(int t=h+1;t<n;t++){
        int a=1<<i,b=1<<j,u=1<<h,v=1<<t;P4[a|b|u|v]=(B(a,b)&B(u,v))^(B(a,u)&B(b,v))^(B(a,v)&B(b,u));
      }
      for(int i=0;i<n;i++)for(int s=0;s<N;s++)if(s&(1<<i))P4[s]^=P4[s^(1<<i)];
    }
    for(int a=1;a<N;a++){
      int z=ainv[a],b=f.rt[f.mul(x,z)],e=f.rt[f.mul(y,z)];if(b<0||e<0)continue;good++;int u=f.mul(a,b),v=f.mul(a,e);assert(u&&v&&u!=v&&u!=a&&v!=a&&(a^u^v));wedge(a,u,v,W,f);
      if(scalar4){assert(!B(a,u)&&!B(a,v)&&!B(u,v));W4.zero();copy(W.v.begin(),W.v.end(),W4.v.begin());int bit=0;bool ok=true;for(int j=0;j<8;j++){int s=(j&1?a:0)^(j&2?u:0)^(j&4?v:0);bit^=P4[s];if(j&&rad[s])ok=false;}if(bit)W4.set(d);W4.add();if(ok){transverse++;A.zero();for(int i=0;i<n;i++)if(a>>i&1)A.set(i);A.add();}}
      W.add();if(!scalar4&&W.rank==d)break;
    }
    int def=d-W.rank;whist[def]+=orb;
    if(def){exceptional++;cout<<"exception orbit="<<idx<<" H="<<x<<","<<y<<" size="<<orb<<" eligible="<<good<<" wedge-def="<<def<<" scalar4="<<scalar4;
      if(scalar4)cout<<" polar-rank="<<brank<<" radical="<<rcount<<" transverse="<<transverse<<" span="<<A.rank<<" quartic-rank-increase="<<(W4.rank-W.rank);
      cout<<endl;
      // These assertions are the entire exceptional-case certificate.
      assert(scalar4&&def==n&&A.rank==n&&W4.rank==W.rank+1);
    }
  }
  cout<<"total="<<all<<" exceptions="<<exceptional<<" deficiencies";for(auto[k,v]:whist)cout<<" "<<k<<":"<<v;cout<<endl;
  if(lo==0&&hi==int(reps.size()))assert(all==(long long)(N-1)*(N-2)/6);
}
