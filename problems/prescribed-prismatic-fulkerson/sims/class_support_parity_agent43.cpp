// Literal five-partition parity versus geometric fixed-class criterion.
// g++ -O3 -std=c++17 class_support_parity_agent43.cpp -o check; ./check 9
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;
struct Layer{U W;vector<int>q;int p=-1,z=-1;};
bool build(const vector<int>&order,U W,Layer&out){
 int n=order.size(),start=0;while(W>>order[start]&1)start++;
 vector<int>q,pos;int run=0;
 for(int i=1;i<=n;i++){int v=order[(start+i)%n];if(W>>v&1){q.push_back(v);pos.push_back(i);run++;}else{if(run%2)return false;run=0;}}
 int k=q.size(),odd=0;
 for(int j=1;j<k;j+=2){int next=(j+1)%k,gap=(pos[next]-pos[j]+n)%n-1;if(gap%2){odd++;out.p=q[j];out.z=q[next];}}
 if(odd!=1)return false;out.W=W;out.q=move(q);return true;
}
bool cert(const Layer&r,const Layer&b,int n){
 int s[128],c[128],p[128];fill(c,c+2*n,-1);int m=r.q.size();
 for(int i=0;i<m;i+=2){int u=r.q[i],v=r.q[i+1];s[u]=v;s[v]=u;u=n+b.q[i];v=n+b.q[i+1];s[u]=v;s[v]=u;}
 int k=0;
 for(int i=0;i<n;i++)if((r.W>>i&1)&&c[i]<0){int x=i,pos=0;while(c[x]<0){c[x]=k;p[x]=pos++;x=s[x];c[x]=k;p[x]=pos++;x=(x+n)%(2*n);}k++;if(k>2)return false;}
 int a=r.p,z=r.z,d=n+b.p,e=n+b.z;if(k==2)return c[a]!=c[z]&&c[d]!=c[e];int l=p[a],h=p[z];if(l>h)swap(l,h);return (l<p[d]&&p[d]<h)^(l<p[e]&&p[e]<h);
}
vector<char> admissible(const vector<int>&order){
 int n=order.size();U F=(1u<<n)-1;vector<char>good(F+1);
 for(U A=1;A<=F;A++)if(__builtin_popcount(A)%2){int first=-1,last=-1;bool ok=true;for(int i=0;i<n;i++)if(A>>order[i]&1){if(first<0)first=i;else if((i-last)%2==0){ok=false;break;}last=i;}good[A]=ok&&((n+first-last)%2);}
 return good;
}
int main(int argc,char**argv){
 if(argc!=2)return 2;int n=atoi(argv[1]);if(n<5||n>11||n%2==0)return 2;
 U F=(1u<<n)-1;vector<int>r(n),b(n);iota(r.begin(),r.end(),0);b=r;
 auto rg=admissible(r);vector<array<U,5>>parts;array<U,5>part{};
 auto gen=[&](auto&&self,U left,int k)->void{if(k==5){if(!left)parts.push_back(part);return;}if(__builtin_popcount(left)<5-k)return;U low=left&-left;for(U A=left;A;A=(A-1)&left)if((A&low)&&rg[A]){part[k]=A;self(self,left^A,k+1);}};
 gen(gen,F,0);cout<<"red parts "<<parts.size()<<endl;
 vector<Layer>R(F+1);vector<char>rr(F+1);for(U W=1;W<F;W++)if(__builtin_popcount(W)>=4&&__builtin_popcount(W)%2==0)rr[W]=build(r,W,R[W]);
 long long total=0,comparisons=0,certs=0;
 do{if(b[1]>b.back())continue;total++;auto bg=admissible(b);vector<char>par(F+1);
  for(auto&p:parts){bool ok=true;for(U A:p)if(!bg[A]){ok=false;break;}if(ok)for(U A:p)par[A]^=1;}
  for(U A=1;A<=F;A++)if(rg[A]&&bg[A]){U W=F^A;Layer blue;bool c=rr[W]&&build(b,W,blue)&&cert(R[W],blue,n);if(c!=par[A]){cerr<<"FAIL "<<n<<" A="<<A<<"\n";return 1;}comparisons++;certs+=c;}
 }while(next_permutation(b.begin()+1,b.end()));
 cout<<"PASS "<<n<<" orders="<<total<<" comparisons="<<comparisons<<" certificates="<<certs<<endl;
}
