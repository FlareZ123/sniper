#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
string rev(string s){reverse(s.begin(),s.end());return s;}
bool pal(const string&s,int a,int b){while(a<b) if(s[a++]!=s[b--])return false; return true;}
bool appendable(string &s,char c){
 int n=s.size(); s.push_back(c);
 for(int i=n-1;i>=0;--i) if(s[i]==c){if(!pal(s,i+1,n-1)){s.pop_back();return false;}break;}
 for(int p=1;p*2<=n+1;++p)if(s[n-p]==c && s.compare(n+1-2*p,p,s,n+1-p,p)==0){s.pop_back();return false;}
 int i=0; for(;i<n;++i)if(s[i]==c&&pal(s,i,n))break;
 if(s.find(s.substr(i))!=(size_t)i){s.pop_back();return false;}
 return true;
}
bool valid(const string&s){string t;for(char c:s)if(!appendable(t,c))return false;return true;}
int n=8,m=6,threshold=291,best=291;string bw;
uint64_t nodes=0,cores=0,skip=0,potential=0,joined=0,leftnodes=0,rightnodes=0,indnodes=0;
int oneside(string&s,char banned){++indnodes;int b=s.size();for(char c='0';c<'0'+n;++c)if(c!=banned&&appendable(s,c)){b=max(b,oneside(s,banned));s.pop_back();}return b;}
void right(string &s){++rightnodes; if((int)s.size()>best){best=s.size();bw=s;cerr<<"NEW "<<best<<" "<<s<<"\n";}for(char c='0';c<'0'+n;++c)if(c!='0'+m&&appendable(s,c)){right(s);s.pop_back();}}
void left(string&s,int corlen,int rmax){++leftnodes;
 if((int)s.size()+rmax-corlen>best){++joined;string t=rev(s);right(t);}
 for(char c='0';c<'0'+n;++c)if(c!='0'+m+1&&appendable(s,c)){left(s,corlen,rmax);s.pop_back();}}
void core(const string&y){++cores; if(cores%10000==0)cerr<<"progress "<<cores<<" best "<<best<<" potential "<<potential<<" indnodes "<<indnodes<<"\n";string A(1,'0'+m),B(1,'0'+m+1),s=A+y+B+rev(y)+A+y+B;int len=s.size();
 // Each tail is over at most m old letters and its adjacent distinguished letter.
 // For n=8, the unconditional tail bound 2*r(7)=290 is insufficient to prune; use actual one-sided maxima.
 int r=oneside(s,'0'+m);if(r+145<=best){++skip;return;}string t=rev(s);int l=oneside(t,'0'+m+1);if(l+r-len<=best){++skip;return;}++potential;left(t,len,r);
}
void enumerate(string &s,int k){++nodes;if(k==m)core(s);for(int x=0;x<min(k+1,m);++x)if(appendable(s,'0'+x)){enumerate(s,max(k,x+1));s.pop_back();}}
int main(){string s;enumerate(s,0);cout<<"nodes "<<nodes<<" cores "<<cores<<" skipped "<<skip<<" potential "<<potential<<" indnodes "<<indnodes<<" leftnodes "<<leftnodes<<" joined "<<joined<<" rightnodes "<<rightnodes<<" best "<<best<<"\n"<<bw<<"\n";}
