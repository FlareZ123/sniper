#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <vector>
#include <string>
#include <unordered_map>
#include "faststate-agent44.hpp"
using namespace std;
string rev(string s){reverse(s.begin(),s.end());return s;}
int n=8,m=6,rm=67,best=291;string bw;
uint64_t nodes=0,cores=0,cheap=0,skip=0,potential=0,joined=0,lefttried=0,righttried=0,indnodes=0;
int bucket=0,buckets=1,depth=8,sub=0,subs=1,subdepth=16;
struct Node{int len,maxlen,match,added,child[ALPH];Node(int l,int q,int p):len(l),maxlen(l),match(q),added(p){fill(begin(child),end(child),-1);}};
struct Tree{vector<Node> v;char banned,marker;string expected;int corlen;unordered_map<string,int>& pal;
 Tree(char b,char c,const string&e,int len,unordered_map<string,int>&p):banned(b),marker(c),expected(e),corlen(len),pal(p){}
 int build(RichState&s,int match=0,int added=-1){int id=v.size(),len=s.s.size()-corlen;v.emplace_back(len,match,added);
  for(char c='0';c<'0'+n;++c)if(c!=banned&&s.append(c)){
   int l=s.nodes.back().len,start=s.s.size()-l,p=-1;
   if(start>s.positions[marker-'0'].back()){
    string u=s.s.substr(start);auto it=pal.find(u);if(it==pal.end())it=pal.emplace(u,pal.size()).first;p=it->second;
   }
   int q=match;if(match==len&&len<(int)expected.size()&&c==expected[len])++q;
   assert(q<(int)expected.size());int t=build(s,q,p);v[id].child[c-'0']=t;v[id].maxlen=max(v[id].maxlen,v[t].maxlen);s.pop();}return id;
 }
};
void rjoin(string&z,int id,const Tree&R,const vector<unsigned char>&seen,int xlen,int xmatch,const string&xrev,const string&core,int k){++righttried;auto &u=R.v[id];if(u.match+xmatch>=k||(u.added>=0&&seen[u.added]))return;
 int total=core.size()+xlen+u.len;if(total>best){best=total;bw=rev(xrev)+core+z;RichState check;check.init(bw);cerr<<"NEW "<<best<<" "<<bw<<"\n";}
 for(int c=0;c<n;++c){int j=u.child[c];if(j<0||R.v[j].maxlen+xlen+(int)core.size()<=best)continue;z.push_back('0'+c);rjoin(z,j,R,seen,xlen,xmatch,xrev,core,k);z.pop_back();}}
void ljoin(string&x,int id,const Tree&L,const Tree&R,const string&core,int k,vector<unsigned char>&seen){++lefttried;auto &u=L.v[id];if(u.maxlen+R.v[0].maxlen+(int)core.size()<=best)return;
 if(u.added>=0){assert(!seen[u.added]);seen[u.added]=1;}
 if(u.len+R.v[0].maxlen+(int)core.size()>best){++joined;string z;rjoin(z,0,R,seen,u.len,u.match,x,core,k);}
 for(int c=0;c<n;++c){int j=u.child[c];if(j<0||L.v[j].maxlen+R.v[0].maxlen+(int)core.size()<=best)continue;x.push_back('0'+c);ljoin(x,j,L,R,core,k,seen);x.pop_back();}
 if(u.added>=0)seen[u.added]=0;
}
void core(const string&y){++cores;int a=0,b=0;for(char c='0';c<'0'+m;++c){a=max(a,(int)y.find(c));b=max(b,(int)y.size()-1-(int)y.rfind(c));}
 int len=3*y.size()+4, lb=rm+1+a, rb=rm+1+b;
 if(len+lb+rb<=best){++cheap;return;}
 string A(1,'0'+m),B(1,'0'+m+1),s=A+y+B+rev(y)+A+y+B;unordered_map<string,int> pal;
 Tree R('0'+m,'0'+m+1,rev(y),len,pal);RichState rs;rs.init(s,false);R.build(rs);indnodes+=R.v.size();if(len+R.v[0].maxlen+lb<=best){++skip;return;}string t=rev(s);Tree L('0'+m+1,'0'+m,y,len,pal);RichState ls;ls.init(t,false);L.build(ls);indnodes+=L.v.size();if(len+L.v[0].maxlen+R.v[0].maxlen<=best){++skip;return;}++potential;vector<unsigned char> seen(pal.size());string x;ljoin(x,0,L,R,s,y.size(),seen);
}
void enumerate(RichState&s,int k,uint64_t hash){if((int)s.s.size()==depth&&hash%buckets!=(unsigned)bucket)return;if((int)s.s.size()==subdepth&&(hash>>32)%subs!=(unsigned)sub)return;++nodes;if(k==m&&((int)s.s.size()>=depth||bucket==0)&&((int)s.s.size()>=subdepth||sub==0))core(s.s);for(int x=0;x<min(k+1,m);++x)if(s.append('0'+x)){enumerate(s,max(k,x+1),hash*1099511628211ULL^(x+1));s.pop();}}
int main(int argc,char**argv){assert(argc>=4);n=stoi(argv[1]);m=n-2;rm=stoi(argv[2]);best=stoi(argv[3]);if(argc>=5&&string(argv[4])=="file"){ifstream f(argv[5]);string y;while(f>>y){RichState t;t.init(y);core(y);if(bw.size()){cout<<"NEW "<<best<<" "<<bw<<"\n";return 0;}}}else{if(argc>=6){bucket=stoi(argv[4]);buckets=stoi(argv[5]);}if(argc>=8){sub=stoi(argv[6]);subs=stoi(argv[7]);}RichState s;enumerate(s,0,14695981039346656037ULL);}cout<<"cores "<<cores<<" cheap "<<cheap<<" skip "<<skip<<" potential "<<potential<<" indnodes "<<indnodes<<" lefttried "<<lefttried<<" joined "<<joined<<" righttried "<<righttried<<" best "<<best<<"\n";return 0;}
