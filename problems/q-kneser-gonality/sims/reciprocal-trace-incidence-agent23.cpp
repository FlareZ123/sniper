// Exact reciprocal-trace incidence census in binary extension fields.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
int main(){
 for(auto [e,d]:vector<pair<int,int>>{{1,4},{1,6},{2,4},{2,6},{3,4}}){
  int n=e*d,q=1<<e,A=1<<n,ord=A-1,poly=0;
  vector<int> lg(A),ex(2*ord);
  for(int p=A+1;p<2*A;p+=2){
   fill(lg.begin(),lg.end(),-1);int x=1,i=0;
   for(;i<ord&&lg[x]<0;i++){lg[x]=i;ex[i]=x;x<<=1;if(x&A)x^=p;}
   if(i==ord&&x==1){poly=p;break;}
  }
  assert(poly);for(int i=0;i<ord;i++)ex[i+ord]=ex[i];
  vector<int> tr(A),idx(A,-1);idx[0]=0;
  for(int i=0;i<q-1;i++)idx[ex[i*(ord/(q-1))]]=i+1;
  for(int x=1;x<A;x++){
   int t=0,j=lg[x];for(int i=0;i<d;i++){t^=ex[j];j=(j*q)%ord;}
   assert(idx[t]>=0);tr[x]=idx[t];
  }
  int minN=A,maxN=0;long long cells=0;
  vector<int> count(q*q);
  for(int c=1;c<A;c++){
   fill(count.begin(),count.end(),0);
   for(int x=1;x<A;x++){
    int v=ex[lg[c]+ord-lg[x]];
    count[tr[x]*q+tr[v]]++;
   }
   for(int b=0;b<q;b++)for(int s=1;s<q;s++){
    int N=count[b*q+s];assert(N>0);minN=min(minN,N);maxN=max(maxN,N);cells++;
   }
  }
  cout<<"q="<<q<<" d="<<d<<" primitive polynomial="<<poly<<" cells="<<cells<<" min="<<minN<<" max="<<maxN<<"\n";
 }
}
