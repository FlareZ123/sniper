// Single-horizon replay wrapper around Agent 150's exact seeded-parity minimax solver in abelian_full150.cpp.
// This preserves the solver's symmetry reductions and bound-cache logic; it is not an independent algorithm.
#include <algorithm>
#include <array>
#include <chrono>
#include <iostream>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
string canon(const string &w){array<int,16> t; t.fill(-1);int c=0;string v;v.reserve(w.size());for(unsigned char x:w){if(t[x]<0)t[x]=c++;v+=char(t[x]);}return v;}
string norm(const string&w){string v=canon(w),u=w;reverse(u.begin(),u.end());u=canon(u);return min(v,u);}
bool safe_insert(const string&w,int p,char x,int q){int n=w.size()+1;string v=w;v.insert(v.begin()+p,x);for(int k=1;2*k<=n;k++){int lo=max(0,p-2*k+1),hi=min(p,n-2*k);if(lo>hi)continue;array<int,16> c{};int nz=0;auto add=[&](int a,int d){if(c[a]==0)nz++;c[a]+=d;if(c[a]==0)nz--;};for(int j=lo;j<lo+k;j++)add(v[j],1);for(int j=lo+k;j<lo+2*k;j++)add(v[j],-1);if(nz==0)return false;for(int i=lo+1;i<=hi;i++){add(v[i-1],-1);add(v[i+k-1],2);add(v[i+2*k-1],-1);if(nz==0)return false;}}return true;}
struct Game {int q; unordered_map<string,int> bound; unsigned long long calls=0; bool survive(const string&w,int h){calls++;if(!h)return true;string key=w;auto it=bound.find(key);if(it!=bound.end()){int s=it->second;if(s>=0&&s>=h)return true;if(s<0&&-s<=h)return false;}int n=w.size(),used=w.empty()?0:1+*max_element(w.begin(),w.end());if(used+h<=q)return true; // new color each move
// prioritize gaps with few safe replies
vector<vector<string>> replies;replies.reserve(n+1);for(int p=0;p<=n;p++){vector<string> r;for(char x=0;x<min(q,used+1);x++){if(!safe_insert(w,p,x,q))continue;string v=w;v.insert(v.begin()+p,x);v=norm(v);r.push_back(move(v));}if(r.empty()){bound[key]=-1;return false;}sort(r.begin(),r.end());r.erase(unique(r.begin(),r.end()),r.end());replies.push_back(move(r));}
sort(replies.begin(),replies.end(),[](auto&a,auto&b){return a.size()<b.size();});for(auto&r:replies){bool ok=false;for(auto&v:r){if(survive(v,h-1)){ok=true;break;}}if(!ok){bound[key]=-h;return false;}}bound[key]=h;return true;}
};
int main(int argc,char**argv){
  if(argc!=3)return 2;
  int q=stoi(argv[1]),h=stoi(argv[2]);
  if(q<1||q>7||h<0||h>20)return 2;
  Game g{q};
  bool alice_survives=g.survive("",h);
  cout<<q<<" "<<h<<" alice_survives "<<alice_survives
      <<" states "<<g.bound.size()<<" calls "<<g.calls<<endl;
  return 0;
}
