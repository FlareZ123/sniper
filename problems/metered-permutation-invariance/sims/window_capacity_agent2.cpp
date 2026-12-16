#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std; using U=__uint128_t;
string show(U x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
int main(int argc,char**argv){assert(argc==4);int s=stoi(argv[1]),h=stoi(argv[2]),K=stoi(argv[3]),B=h+1;assert(s>=1&&h>=1&&K>=1);U cap=1;for(int m=0;m<K;m++){assert(cap<=~U(0)/B);cap*=B;}int N=1;for(int j=0;j<s;j++){assert(N<=INT32_MAX/B);N*=B;}int radix=N/B;vector<int> ids(N,-1),states;vector<int> tr;vector<int> ct(h+1);for(int q=0;q<N;q++){fill(ct.begin(),ct.end(),0);int p=q;for(int j=0;j<s;j++){int a=p%B;p/=B;if(a)ct[a]++;}int r=0;bool valid=true;for(int j=1;j<=h;j++){r+=ct[j];ct[j]=r;if(r>j)valid=false;}if(!valid)continue;ids[q]=states.size();states.push_back(q);bool permit=true;for(int a=h;a>=0;a--){if(a&&ct[a]>=a)permit=false;tr.push_back(a==0||permit?(q%radix)*B+a:-1);}}int ns=states.size();for(int &v:tr)if(v>=0){v=ids[v];assert(v>=0);}cerr<<"states "<<ns<<endl;int D=K+1;vector<U>a((size_t)ns*D),b((size_t)ns*D);a[0]=1;cout<<"0 1\n";for(int m=1;m<=K;m++){fill(b.begin(),b.end(),0);for(int q=0;q<ns;q++){U* p=a.data()+(size_t)q*D;for(int letter=h;letter>=0;letter--){int v=tr[q*B+h-letter];if(v<0)continue;U* dst=b.data()+(size_t)v*D+(letter==0);for(int d=0;d<m;d++)dst[d]+=p[d];}}a.swap(b);vector<U>res(m+1);for(int q=0;q<ns;q++)for(int d=0;d<=m;d++)res[d]+=a[(size_t)q*D+d];cout<<m;for(U x:res)cout<<" "<<show(x);cout<<"\n";if(m%5==0)cerr<<m<<endl;}}
