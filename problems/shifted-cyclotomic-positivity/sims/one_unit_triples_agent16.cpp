// C++17 exact diagnostic of one-unit minimal deficient triples, Agent16.
// g++ -O3 -std=c++17 one_unit_triples_agent16.cpp -o triples && ./triples
// Fixed maximum 1000 keeps all integer operations safely within signed 64 bits.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
bool in2(int n,int a,int b){
 int g=gcd(a,b); if(n%g)return false; n/=g;a/=g;b/=g;
 if(n>a*b-a-b)return true;
 if(a>b)swap(a,b);
 for(int y=0;y<a&&b*y<=n;y++)if((n-b*y)%a==0)return true;
 return false;
}
bool in3(int n,int a,int b,int c){
 for(int z=0;c*z<=n;z++)if(in2(n-c*z,a,b))return true;
 return false;
}
bool reg(int C,array<int,5>w,const vector<vector<int>>&ds){
 for(int wi:w)for(int d:ds[wi]){
  int l=0,r=0;for(int u:w){l+=u%d==0;r+=(C-u)%d==0;}
  if(l>r)return false;
 }return true;
}
bool pos(int C,array<int,5>w){
 int T=0;for(int x:w)T+=C-2*x;T/=2;
 vector<ll>p(T+1);p[0]=1;
 for(int x:w)for(int i=x;i<=T;i++)p[i]+=p[i-x];
 for(int x:w){int b=C-x;for(int i=T;i>=b;i--)p[i]-=p[i-b];}
 for(int i=0;i<=T;i++)if(p[i]<0)return false;return true;
}
int main(){
 const int Cmax=1000;vector<vector<int>>ds(Cmax+1);
 for(int d=1;d<=Cmax;d++)for(int x=d;x<=Cmax;x+=d)ds[x].push_back(d);
 ll candidates=0,gap=0,allreg=0,negative=0,allcommon=0,internal=0,split_fail=0;
 for(int C=5;C<=Cmax;C++){
  int M=C-1;
  for(int h=2;2*h<C;h++){
   int N=C-h;vector<int>v;
   set_union(ds[M].begin(),ds[M].end(),ds[N].begin(),ds[N].end(),back_inserter(v));
   v.erase(remove_if(v.begin(),v.end(),[&](int a){return a<=1||2*a>=C;}),v.end());
   for(int i=0;i<(int)v.size();i++)for(int j=i;j<(int)v.size();j++)
    if(in2(M,v[i],v[j])&&in2(N,v[i],v[j]))
    for(int k=j;k<(int)v.size();k++){
     int a=v[i],b=v[j],c=v[k];
     if(gcd(gcd(a,b),c)!=1)continue;
     if(!in2(M,a,c)||!in2(N,a,c)||!in2(M,b,c)||!in2(N,b,c))continue;
     candidates++;
     if(in3(C,a,b,c))continue;
     gap++;
     if(!reg(C,{1,h,a,b,c},ds))continue;
     allreg++;negative+=!pos(C,{1,h,a,b,c});
     allcommon+=(M%a==0&&M%b==0&&M%c==0)||(N%a==0&&N%b==0&&N%c==0);
     internal+=(C-a)%h==0||(C-b)%h==0||(C-c)%h==0;
     array<int,3>w={a,b,c};bool split=false;
     do{
      for(int X:{M,N}){
       int Y=M+N-X;int g=gcd(w[0],w[1]);int L=lcm(w[0],w[1]);
       if(X%L==0&&Y%(g*w[2])==0&&(X==L||Y==g*w[2]))split=true;
      }
     }while(next_permutation(w.begin(),w.end()));
     split_fail+=!split;
    }
  }
 }
 cout<<"C<=1000 pair_eligible="<<candidates<<" gaps="<<gap<<" regular="<<allreg
     <<" negative="<<negative<<" all_common="<<allcommon<<" internal_h="<<internal
     <<" outside_h="<<allreg-internal<<" split_fail="<<split_fail<<"\\n";
 assert(candidates==14175257&&gap==44262&&allreg==3631&&negative==0&&allcommon==0&&internal==3292&&split_fail==0);
}
