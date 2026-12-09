#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
using namespace std;
string rev(string s){reverse(s.begin(),s.end());return s;}
bool palindrome(const string&s,int a,int b){while(a<b) if(s[a++]!=s[b--])return false; return true;}
// Given a rich square-free prefix, append iff the result is rich and square-free.
bool appendable(string &s,char c){
 int n=s.size(); s.push_back(c);
 for(int i=n-1;i>=0;--i) if(s[i]==c){if(!palindrome(s,i+1,n-1)){s.pop_back();return false;}break;}
 for(int p=1;p*2<=n+1;++p)if(s[n-p]==c && s.compare(n+1-2*p,p,s,n+1-p,p)==0){s.pop_back();return false;}
 int i=0; for(;i<n;++i)if(s[i]==c&&palindrome(s,i,n))break;
 if(s.find(s.substr(i))!=(size_t)i){s.pop_back();return false;}
 return true;
}
bool valid(const string&s){string t;for(char c:s)if(!appendable(t,c))return false;return true;}
int n=8,m=6,rm=67,threshold=291,best=291;string bw;
int bucket=0,buckets=1,depth=8,sub=0,subs=1,subdepth=16;uint64_t nodes=0,cores=0,cheap=0,skip=0,potential=0,joined=0,leftnodes=0,rightnodes=0,indnodes=0;
int oneside(string&s,char banned){++indnodes;int b=s.size();for(char c='0';c<'0'+n;++c)if(c!=banned&&appendable(s,c)){b=max(b,oneside(s,banned));s.pop_back();}return b;}
void right(string &s){++rightnodes; if((int)s.size()>best){best=s.size();bw=s;cerr<<"NEW "<<best<<" "<<s<<"\n";}for(char c='0';c<'0'+n;++c)if(c!='0'+m&&appendable(s,c)){right(s);s.pop_back();}}
void left(string&s,int corlen,int rmax){++leftnodes;
 if((int)s.size()+rmax-corlen>best){++joined;string t=rev(s);right(t);}
 for(char c='0';c<'0'+n;++c)if(c!='0'+m+1&&appendable(s,c)){left(s,corlen,rmax);s.pop_back();}}
void core(const string&y){++cores; if(cores%100000==0)cerr<<"progress "<<cores<<" best "<<best<<" cheap "<<cheap<<" potential "<<potential<<" indnodes "<<indnodes<<"\n";
 int a=0,b=0;for(char c='0';c<'0'+m;++c){a=max(a,(int)y.find(c));b=max(b,(int)y.size()-1-(int)y.rfind(c));}
 // From Vesti Lemma 2.7: if the outer adjacent marker recurs, its intervening palindrome
 // has a unique center c and the remainder omits c; its half is forced by the complete return to c.
 int len=3*y.size()+4, lb=rm+1+a, rb=rm+1+b;
 if(len+lb+rb<=best){++cheap;return;}
 string A(1,'0'+m),B(1,'0'+m+1),s=A+y+B+rev(y)+A+y+B;
 int r=oneside(s,'0'+m);if(r+lb<=best){++skip;return;}string t=rev(s);int l=oneside(t,'0'+m+1);if(l+r-len<=best){++skip;return;}++potential;left(t,len,r);
}
void enumerate(string &s,int k,uint64_t hash){if((int)s.size()==depth&&hash%buckets!=(unsigned)bucket)return;if((int)s.size()==subdepth&&(hash>>32)%subs!=(unsigned)sub)return;++nodes;if(k==m&&((int)s.size()>=depth||bucket==0)&&((int)s.size()>=subdepth||sub==0))core(s);for(int x=0;x<min(k+1,m);++x)if(appendable(s,'0'+x)){enumerate(s,max(k,x+1),hash*1099511628211ULL^(x+1));s.pop_back();}}
int main(int argc,char**argv){if(argc>=2&&string(argv[1])=="9"){n=9;m=7;rm=145;threshold=629;best=629;}if(argc>=4){bucket=stoi(argv[2]);buckets=stoi(argv[3]);}if(argc==6){sub=stoi(argv[4]);subs=stoi(argv[5]);assert(sub>=0&&sub<subs);}assert(bucket>=0&&bucket<buckets);string s;enumerate(s,0,14695981039346656037ULL);cout<<"n "<<n<<" bucket "<<bucket<<" of "<<buckets<<" sub "<<sub<<" of "<<subs<<" nodes "<<nodes<<" cores "<<cores<<" cheap "<<cheap<<" skipped "<<skip<<" potential "<<potential<<" indnodes "<<indnodes<<" leftnodes "<<leftnodes<<" joined "<<joined<<" rightnodes "<<rightnodes<<" best "<<best<<"\n"<<bw<<"\n";return 0;}
