#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using H=array<int,6>;
struct Word {string s;int g;}; vector<Word>w; U tr[40][64], pp[40][40]; int L; vector<H>best; uint64_t nodes=0, tests=0;
int bit(string s){int x=1;for(char c:s)x=x*2+(c=='b');return x;}
string unbit(int x){string s;while(x>1){s+=((x&1)?'b':'a');x>>=1;}reverse(s.begin(),s.end());return s;}
bool pre(const string&a,const string&b){return a.size()<=b.size()&&b.compare(0,a.size(),a)==0;}
U resid(const string&a,const string&b){if(pre(a,b))return U(1)<<bit(b.substr(a.size()));if(pre(b,a))return U(1)<<bit(a.substr(b.size()));return 0;}
bool dominates(const H&a,const H&b){for(int i=0;i<6;i++)if(a[i]<b[i])return false;return true;}
bool ud(U mask,U initial){tests++; U seen=0,front=initial;while(front){int i=__builtin_ctzll(front);front&=front-1;if(i==1)return false;if(seen>>i&1)continue;seen|=U(1)<<i;U choices=mask;while(choices){int j=__builtin_ctzll(choices);choices&=choices-1;front|=tr[j][i];}front&=~seen;}return true;}
void dfs(int i,U mask,U initial,H h,H ub){nodes++;for(auto &b:best)if(dominates(b,ub))return; if(i==L){best.erase(remove_if(best.begin(),best.end(),[&](H b){return dominates(h,b);}),best.end());best.push_back(h);return;}int g=w[i].g;U in=initial,choices=mask;while(choices){int j=__builtin_ctzll(choices);choices&=choices-1;in|=pp[i][j];}U nm=mask|(U(1)<<i);if(ud(nm,in)){H hh=h;hh[g]++;dfs(i+1,nm,in,hh,ub);}ub[g]--;dfs(i+1,mask,initial,h,ub);}
int main(int argc,char**argv){int m=stoi(argv[1]);for(int b=1;b<=2;b++)for(int a=1;a<=3;a++){string s=string(a,'a')+string(b,'b');do{w.push_back({s,(b-1)*3+a-1});}while(next_permutation(s.begin(),s.end()));} L=w.size(); if(m)w.push_back({string(m,'b'),-1});assert(m<=6); // residual strings <= 5, bit index<=63
 for(int i=0;i<(int)w.size();i++){for(int k=2;k<64;k++)tr[i][k]=resid(w[i].s,unbit(k));for(int j=0;j<i;j++)pp[i][j]=pp[j][i]=resid(w[i].s,w[j].s);}
 // for m=6, transition from residual to longer word max 5 remaining; initial from positive words begins nonempty, length>=1.
 H h{},ub{};for(int i=0;i<L;i++)ub[w[i].g]++;dfs(0,m?(U(1)<<L):0,0,h,ub);sort(best.begin(),best.end());cerr<<"m="<<m<<" nodes="<<nodes<<" tests="<<tests<<" maximal="<<best.size()<<"\n";for(auto b:best){for(int i=0;i<6;i++)cout<<b[i]<<(i==5?'\n':' ');} }
