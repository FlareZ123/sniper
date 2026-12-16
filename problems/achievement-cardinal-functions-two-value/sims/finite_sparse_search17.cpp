#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
int main(int argc,char**argv){
 int maxw=argc>1?atoi(argv[1]):40, maxn=argc>2?atoi(argv[2]):10, maxsum=argc>3?atoi(argv[3]):200;
 const int cap=6; vector<int> targets={ (1<<1)|(1<<2)|(1<<5), (1<<1)|(1<<3)|(1<<5), (1<<1)|(1<<2)|(1<<6), (1<<1)|(1<<2)|(1<<5)|(1<<6), (1<<1)|(1<<3)|(1<<5)|(1<<6) }; int all=(1<<targets.size())-1; vector<int> w; U nodes=0; int found=0;
 function<void(vector<unsigned char> const&,int,int)> dfs=[&](auto const &p,int start,int valid){
  ++nodes; int s=p.size()-1, n=w.size(); if(n>=maxn||!valid||found==all)return;
  int fixed=0;
  for(int a=start;a<=maxw&&s+a<=maxsum;a++){
   if(a==start){for(int j=0;j<a&&j<=s;j++)if(p[j])fixed|=1<<p[j];}
   else if(a-1<=s&&p[a-1])fixed|=1<<p[a-1];
   int v=valid&~found; for(int t=0;t<(int)targets.size();t++)if((v>>t&1)&&(fixed&~targets[t]))v^=1<<t;
   if(!v)break;
   vector<unsigned char> q(s+a+1,0); bool bad=false; int m=0;
   for(int j=0;j<=s+a;j++){int c=(j<=s?p[j]:0)+(j>=a?p[j-a]:0); if(c>cap){bad=true;break;}q[j]=c;if(c)m|=1<<c;}
   if(bad)continue;
   w.push_back(a);
   for(int t=0;t<(int)targets.size();t++)if((v>>t&1)&&!(found>>t&1)&&m==targets[t]){found|=1<<t;cerr<<"FOUND mask "<<m<<" weights";for(int e:w)cerr<<" "<<e;cerr<<" nodes="<<nodes<<endl;}
   if(n+1<maxn)dfs(q,a,v&~found);
   w.pop_back();
  }
 };
 for(int a=1;a<=maxw&&found!=all;a++) {w={a};vector<unsigned char> p(a+1);p[0]=p[a]=1;dfs(p,a,all&~found);cerr<<"first="<<a<<" nodes="<<nodes<<" found="<<found<<endl;}
}
