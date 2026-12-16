#pragma once
#include <array>
#include <vector>
#include <string>
#include <algorithm>
#include <cstring>
#include <cassert>
#include <stdexcept>
using namespace std;
constexpr int ALPH=24;
struct PalNode { int len, link, parent; unsigned char symbol; array<int,ALPH> next; PalNode(int l,int q,int p=-1,int c=0):len(l),link(q),parent(p),symbol(c){next.fill(-1);} };
struct RichState {
 string s;vector<PalNode> nodes;vector<int> lasts;array<vector<int>,ALPH> positions;
 RichState(){nodes.reserve(1024);lasts.reserve(1024);s.reserve(1024);nodes.emplace_back(-1,0);nodes.emplace_back(0,0);lasts.push_back(1);}
 int extlink(int p,char c) const {int n=s.size();while(nodes[p].len>=0){int i=n-1-nodes[p].len;if(i>=0&&s[i]==c)break;p=nodes[p].link;}return p;}
 bool append(char c,bool check_square=true){int k=c-'0',n=s.size();assert(k>=0&&k<ALPH);int p=extlink(lasts.back(),c);if(nodes[p].next[k]>=0)return false;
   if(check_square){auto &occ=positions[k];for(int j=(int)occ.size()-1;j>=0;--j){int d=n-occ[j];if(2*d>n+1)break; if(!memcmp(s.data()+n+1-2*d,s.data()+n+1-d,d-1))return false;}}
   int len=nodes[p].len+2,link=1;if(len>1){int q=extlink(nodes[p].link,c);link=nodes[q].next[k];assert(link>=0);}
   int id=nodes.size();nodes[p].next[k]=id;nodes.emplace_back(len,link,p,k);lasts.push_back(id);positions[k].push_back(n);s.push_back(c);return true;
 }
 void pop(){auto &p=nodes.back();nodes[p.parent].next[p.symbol]=-1;positions[p.symbol].pop_back();lasts.pop_back();nodes.pop_back();s.pop_back();}
 void init(const string&t,bool check_square=true){assert(s.empty());for(char c:t){bool ok=append(c,check_square);if(!ok)throw runtime_error("invalid initial word");}}
};
