#include <bits/stdc++.h>
using namespace std;
using P=vector<int>;
using Key=__uint128_t;

Key canonical(const P&B){
  int n=B.size();Key best=~Key(0);int pos[17];
  for(int i=0;i<n;i++)pos[B[i]]=i;
  for(int z=0;z<n;z++)for(int s:{1,-1})for(int d:{1,-1}){
    Key v=0;int at=pos[z];
    for(int i=0;i<n;i++){
      int a=s*(B[at]-z);if(a<0)a+=n;
      v=(v<<5)|a;at+=d;if(at<0)at+=n;if(at>=n)at-=n;
    }
    best=min(best,v);
  }
  return best;
}

P decode(Key v,int n){
  P a(n);
  for(int i=n-1;i>=0;i--){a[i]=v&31;v>>=5;}
  return a;
}

int main(int argc,char**argv){
  assert(argc==3);
  ifstream in(argv[1]);assert(in);
  set<Key>out;P B(17);
  while(in>>B[0]){
    for(int i=1;i<17;i++)assert(bool(in>>B[i]));
    vector<int>seen(17,0);
    for(int x:B){assert(0<=x&&x<17);assert(!seen[x]);seen[x]=1;}
    out.insert(canonical(B));
    P I(17);for(int i=0;i<17;i++)I[B[i]]=i;
    out.insert(canonical(I));
  }
  ofstream f(argv[2]);assert(f);
  for(Key v:out){auto p=decode(v,17);for(int x:p)f<<x<<' ';f<<'\n';}
  cerr<<"canonical plus inverse="<<out.size()<<"\n";
}
