#include <bits/stdc++.h>
using namespace std;
using P=vector<int>;

int main(int argc,char**argv){
  assert(argc==3);
  ifstream in(argv[1]);assert(in);
  set<P> base;P B(17);
  while(in>>B[0]){
    for(int i=1;i<17;i++)assert(bool(in>>B[i]));
    vector<int>seen(17,0);
    for(int x:B){assert(0<=x&&x<17);assert(!seen[x]);seen[x]=1;}
    base.insert(B);
    P I(17);for(int i=0;i<17;i++)I[B[i]]=i;
    base.insert(I);
  }
  set<P> out;
  for(const auto&b:base)
    for(int z=0;z<17;z++)for(int s:{1,-1})
      for(int a=0;a<17;a++)for(int d:{1,-1}){
        P q(17);
        for(int i=0;i<17;i++){
          int x=b[(a+d*i+17)%17];
          q[i]=(s*(x-z)+17)%17;
        }
        out.insert(q);
      }
  ofstream f(argv[2]);assert(f);
  for(const auto&q:out){for(int x:q)f<<x<<' ';f<<'\n';}
  cerr<<"base="<<base.size()<<" rooted/oriented unique="<<out.size()<<"\n";
}
