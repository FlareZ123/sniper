#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int FAC[]={1,1,2,6,24,120,720,5040,40320,362880};
constexpr int OFF[]={0,0,4,20,116};
constexpr int COLS=884;
int permrank(const vector<int>&w,const vector<int>&idx){int ans=0,k=idx.size();for(int i=0;i<k;i++){int b=0;for(int j=i+1;j<k;j++)b+=w[idx[i]]>w[idx[j]];ans+=b*FAC[k-1-i];}return ans;}
struct Tuple{vector<int> idx;int flags;};
int main(int argc,char**argv){if(argc!=2)return 2;for(int n=4;n<=9;n++){
 vector<Tuple> tuples[5];
 for(int k=1;k<=4;k++)for(int mask=0;mask<(1<<n);mask++)if(__builtin_popcount((unsigned)mask)==k){vector<int>p;for(int i=0;i<n;i++)if(mask>>i&1)p.push_back(i);int f=0;for(int i=0;i+1<k;i++)if(p[i+1]==p[i]+1)f|=1<<i;if(p[0]==0)f|=1<<(k-1);if(p.back()==n-1)f|=1<<k;tuples[k].push_back({p,f});}
 ofstream out(string(argv[1])+"/pat"+to_string(n)+".bin",ios::binary);vector<int>w(n);iota(w.begin(),w.end(),0);uint8_t row[COLS];int cnt=0;
 do{fill(row,row+COLS,0);for(int k=1;k<=4;k++)for(auto&t:tuples[k]){int i=OFF[k]+(permrank(w,t.idx)<<(k+1)),f=t.flags;for(int s=f;;s=(s-1)&f){row[i+s]++;if(!s)break;}}
 out.write((char*)row,COLS);cnt++;}while(next_permutation(w.begin(),w.end()));cerr<<n<<" "<<cnt<<"\n";
}}
