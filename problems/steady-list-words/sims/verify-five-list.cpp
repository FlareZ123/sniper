#include <algorithm>
#include <cassert>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using S=string;
constexpr int K=8,Q=5;
vector<S> states;
unordered_set<S> forbidden, prefix;
unordered_map<S,int> id;
vector<vector<int>> edges;
S canon(const S&s,int st=0,int en=-1){
 if(en<0)en=s.size();
 S z; z.reserve(en-st); int a[64]; fill(a,a+64,-1); int k=0;
 for(int i=st;i<en;i++){unsigned char x=s[i]; if(a[x]<0)a[x]=k++; z+=char(a[x]);}
 return z;
}
bool valid_new(const S&s){
 int n=s.size();
 for(int p=1;p<=K&&2*p<=n;p++){
  bool sq=true;
  for(int i=n-2*p;i<n-p;i++)if(s[i]!=s[i+p]){sq=false;break;}
  if(sq)return false;
  if(2*p+1>n)continue;
  int a=n-2*p-1;
  for(int del=1;del<2*p;del++){
   bool bad=true;
   for(int i=0;i<p;i++){int j=i+p;if(s[a+i+(i>=del)]!=s[a+j+(j>=del)]){bad=false;break;}}
   if(bad)return false;
  }
 }
 return true;
}
bool prefix_valid(const S&s){
 S z;for(size_t i=0;i+1<s.size();i++){z+=s[i];if(!valid_new(z))return false;}return true;
}
void add(const S&s){
 // Candidate is forbidden by construction. Both one-shorter factors must be valid.
 if(!prefix_valid(s))return;S t=s.substr(1);if(!valid_new(t))return;
 S z=canon(s);forbidden.insert(z);for(int i=0;i<(int)z.size();i++)prefix.insert(z.substr(0,i));
}
void gen(S&s,int d){
 int p=s.size();if(p){add(s+s);for(int c=0;c<=d;c++)for(int i=1;i<2*p;i++){
  S z=s+s;z.insert(z.begin()+i,char(c));add(z);
 }}
 if(p==K)return;
 for(int c=0;c<=d;c++){s+=char(c);if(valid_new(s))gen(s,max(d,c+1));s.pop_back();}
}
int main(){
 S s;gen(s,0);
 cout<<"forbidden "<<forbidden.size()<<" states "<<prefix.size()<<endl;
 states.assign(prefix.begin(),prefix.end());
 sort(states.begin(),states.end(),[](auto&a,auto&b){if(a.size()!=b.size())return a.size()<b.size();return a<b;});
 for(int i=0;i<(int)states.size();i++)id[states[i]]=i+1;
 edges.resize(states.size());
 for(int i=0;i<(int)states.size();i++){
  S s=states[i];int d=0;for(unsigned char c:s)d=max(d,c+1);
  for(int c=0;c<=d;c++){
   S z=s+char(c);int next=-1;
   for(int st=0;st<=(int)z.size();st++){
    S t=canon(z,st);if(forbidden.count(t)){next=0;break;}
    auto it=id.find(t);if(it!=id.end()&&next<0)next=it->second;
   }
   assert(next>=0);edges[i].push_back(next);
  }
  for(int j=1;j<Q;j++)edges[i].push_back(edges[i].back());
 }
 assert(forbidden.size()==3109&&states.size()==12319);
 vector<int>w(states.size()+1,10000),v(w);w[0]=0;int rounds=0;
 while(true){
  rounds++;
  for(int i=0;i<(int)states.size();i++){
   vector<int> x;for(int j:edges[i])x.push_back(w[j]);sort(x.begin(),x.end());
   int z=20*accumulate(x.begin(),x.begin()+Q,0)/49;
   if(z<4000)z=0;v[i+1]=min(w[i+1],z);
  }
  v[0]=0;if(w==v)break;w.swap(v);assert(rounds<1000);
 }
 assert(states[0].empty()&&w[1]==10000);int count=0,minpos=10000;
 for(int i=0;i<(int)states.size();i++){
  assert(w[i+1]==0||(w[i+1]>=4000&&w[i+1]<=10000));
  if(w[i+1]){count++;minpos=min(minpos,w[i+1]);}
  vector<int>x;for(int j:edges[i])x.push_back(w[j]);sort(x.begin(),x.end());
  assert(20*accumulate(x.begin(),x.begin()+Q,0)>=49*w[i+1]);
 }
 assert(49326643LL>0);
 cout<<"rounds="<<rounds<<" positive="<<count<<" minimum_positive="<<minpos<<" empty="<<w[1]<<"\n";
}
