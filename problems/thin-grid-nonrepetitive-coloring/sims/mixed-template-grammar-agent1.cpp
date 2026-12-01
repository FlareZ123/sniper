#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
#include <set>
#include <map>
#include <chrono>
#include "width-three-conflict-agent4.hpp"
using namespace std; using U=uint64_t;
vector<array<int,5>> P;int ix[5][5];vector<pair<int,int>> pairs;
void init(){array<int,5>p={0,1,2,3,4};do{P.push_back(p);}while(next_permutation(p.begin(),p.end()));for(int a=0;a<5;a++)for(int b=a+1;b<5;b++){ix[a][b]=ix[b][a]=pairs.size();pairs.emplace_back(a,b);}}
string applymask(string m,const array<int,5>&p){string t=m;for(int i=0;i<10;i++){auto[a,b]=pairs[i];t[ix[p[a]][p[b]]]=m[i];}return t;}
string normmask(string s){string t=s;for(auto&p:P)t=min(t,applymask(s,p));return t;}
string normword(const string&s,const vector<array<int,5>>&Aut){string t=s;for(auto&p:Aut)for(int rev=0;rev<2;rev++){string u=s;for(int i=0;i<(int)s.size();i+=3){if(rev)swap(u[i],u[i+2]);for(int j=0;j<3;j++)u[i+j]=char('0'+p[u[i+j]-'0']);}t=min(t,u);}return t;}
vector<string>templates(int K){set<string> S;for(int mix=0;mix<1024;mix++)if(__builtin_popcount(mix)==K){int k=10-K;for(int a=0;a<(1<<k);a++){string s;int j=0;for(int i=0;i<10;i++)s+=char('0'+((mix>>i)&1?3:1+((a>>j++)&1)));S.insert(normmask(s));}}return {S.begin(),S.end()};}
bool allowed(string&m,int a,int b,int type){return a!=b&&((m[ix[a][b]]-'0')&type);}

struct Census {vector<int> counts; set<string> words;};
Census census(string m,int N){
 vector<array<int,5>> Aut;for(auto&p:P)if(applymask(m,p)==m)Aut.push_back(p);
 vector<string> cols;for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)
  if(allowed(m,a,b,1)&&allowed(m,b,c,1))cols.push_back(string{char('0'+a),char('0'+b),char('0'+c)});
 set<string> cur={""};vector<int> counts;
 for(int n=1;n<=N;n++){
  set<string> next;
  for(const auto&s:cur)for(const auto&c:cols){
   bool ok=true;if(!s.empty())for(int k=0;k<3;k++)if(!allowed(m,s[s.size()-3+k]-'0',c[k]-'0',2))ok=false;
   if(ok){string t=s+c;if(!Check(t).bad(s.size()))next.insert(normword(t,Aut));}
  }
  cur=move(next);counts.push_back(cur.size());if(cur.empty())break;
 }
 return {counts,cur};
}
char bar(char a){assert(a>='1'&&a<='4');return ((a-'0')%2)?a+1:a-1;}
string A(char a){return string{'0',a,'0'};}
string N(char a){return string{bar(a),a,bar(a)};}
string motif(char a,char b,int turn,int side){
 string s=A(a)+string{bar(a),'0',bar(b)}+A(b)+N(bar(a))+N(b);
 s+=turn?string{'0',a,bar(a)}+N(b)+N(bar(a)):N(a);
 if(side)for(size_t i=0;i<s.size();i+=3)swap(s[i],s[i+2]);return s;
}
void grammar(const string&s){
 int n=s.size()/3;vector<int> pos;
 for(int i=0;i+2<n;i++){
  char a=s[3*i+1],b=s[3*i+7];
  if(a!='0'&&b!='0'&&(a<'3')!=(b<'3')&&s.substr(3*i,3)==A(a)&&s.substr(3*i+6,3)==A(b)&&s[3*i+4]=='0')pos.push_back(i);
 }
 assert(pos.size()>=3&&pos.front()<=8&&n-1-pos.back()<=10);
 vector<array<int,2>> modes;
 for(size_t k=0;k+1<pos.size();k++){
  int i=pos[k],j=pos[k+1],d=j-i;assert(d==6||d==8);int turn=d==8;
  char a=s[3*i+1],b=s[3*i+7];assert(s[3*j+1]==b);
  assert(s[3*j+7]==(turn?a:bar(a)));
  int found=-1;for(int side=0;side<2;side++)if(s.substr(3*i,3*d)==motif(a,b,turn,side)){assert(found<0);found=side;}
  assert(found>=0);modes.push_back({turn,found});
 }
 for(size_t i=0;i+1<modes.size();i++)if(modes[i][0])assert(modes[i+1][1]==1-modes[i][1]);
}
int main(){
 init();auto T=templates(4);assert(T.size()==165);map<int,int> deaths;int survivors=0;
 for(auto&m:T){auto C=census(m,22);if(C.words.empty())deaths[C.counts.size()]++;else{
  assert(m=="1223223133"&&C.words.size()==486);survivors++;}}
 const map<int,int> want={{2,1},{3,3},{4,35},{5,6},{6,31},{8,51},{9,22},{10,14},{14,1}};
 assert(deaths==want&&survivors==1&&normmask("3333122221")=="1223223133");
 cout<<"PASS 165 templates; unique surviving four-mixed template at 22 columns"<<endl;
 auto C=census("3333122221",30);
 const vector<int> wantcounts={6,18,83,162,240,336,399,338,362,322,343,276,275,240,248,220,263,278,384,390,502,486,665,712,999,1026,1328,1270,1699,1770};
 assert(C.counts==wantcounts&&C.words.size()==1770);
 for(auto&s:C.words)grammar(s);
 cout<<"PASS 1770 canonical 30-column words; forced marker grammar and boundaries"<<endl;
}
