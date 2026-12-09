// Dependency trim for CaDiCaL text LRAT; output compact binary LRAT.
// This is an untrusted optimizer: the output is checked by Lean Std LRAT.
#include <algorithm>
#include <cassert>
#include <charconv>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
static void enc(ostream& o,int64_t x){
  uint64_t n=x<0?2*uint64_t(-x)+1:2*uint64_t(x);
  while(n>=128){o.put(char((n&127)|128));n>>=7;}o.put(char(n));
}
static vector<int> ints(const string& s,size_t p){
 vector<int> v;
 while(p<s.size()){
  while(p<s.size()&&(s[p]==' '||s[p]=='\t'||s[p]=='\r'))++p;
  if(p==s.size())break;
  int x;auto [q,e]=from_chars(s.data()+p,s.data()+s.size(),x);
  if(e!=errc())throw runtime_error("invalid integer");
  v.push_back(x);p=q-s.data();
 }return v;
}
int main(int argc,char**argv){
 if(argc!=4){cerr<<"usage: trim input.lrat output.lrat initial-clause-count\n";return 2;}
 int base=stoi(argv[3]),maxid=base,empty=0;string s;ifstream f(argv[1]);
 vector<streamoff> off(base+1,-1);
 for(;;){auto at=f.tellg();if(!getline(f,s))break;if(s.empty()||s[0]=='c')continue;
  size_t p=s.find(' ');if(p==string::npos)throw runtime_error("missing space");int id=stoi(s.substr(0,p));
  if(s[p+1]=='d')continue;
  if(id!=maxid+1)throw runtime_error("noncontiguous input additions");
  maxid=id;off.push_back(at);if(s[p+1]=='0')empty=id;
 }
 if(!empty)throw runtime_error("no empty clause");
 vector<uint8_t> used(maxid+1);used[empty]=1;size_t keep=0;
 f.clear();
 for(int id=empty;id>base;--id)if(used[id]){
  ++keep;f.seekg(off[id]);getline(f,s);auto v=ints(s,s.find(' ')+1);auto z=find(v.begin(),v.end(),0);
  if(z==v.end()||v.back()!=0)throw runtime_error("missing zero");
  for(++z;z!=v.end();++z){int q=abs(*z);if(q>=id)throw runtime_error("forward reference");if(q>base)used[q]=1;}
 }
 vector<int> mp(maxid+1);for(int i=1;i<=base;++i)mp[i]=i;int cur=base;
 for(int id=base+1;id<=empty;++id)if(used[id])mp[id]=++cur;
 f.clear();f.seekg(0);ofstream out(argv[2],ios::binary);
 while(getline(f,s)){
  if(s.empty()||s[0]=='c')continue;size_t p=s.find(' ');int id=stoi(s.substr(0,p));
  if(s[p+1]=='d'){
   auto v=ints(s,p+2);bool start=false;
   for(int q:v){if(q==0)break;if(q<0||q>maxid)throw runtime_error("bad delete");if(!mp[q])continue;
    if(!start){out.put('d');start=true;}enc(out,mp[q]);}
   if(start)enc(out,0);continue;
  }
  if(id>empty)break;if(!used[id])continue;
  auto v=ints(s,p+1);out.put('a');enc(out,mp[id]);bool hint=false;
  for(int q:v){if(!hint){enc(out,q);if(!q)hint=true;}else{if(!q){enc(out,0);continue;}int z=abs(q);if(z>maxid||!mp[z])throw runtime_error("lost hint");enc(out,q<0?-mp[z]:mp[z]);}}
  if(id==empty)break;
 }
 cerr<<"kept "<<keep<<" / "<<(empty-base)<<" additions\n";
}
