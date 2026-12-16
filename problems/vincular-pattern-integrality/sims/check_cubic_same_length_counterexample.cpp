#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
// Every row specifies ordinary relative order and two required adjacency sets.
const array<string,20> pats={"34251","35241","41532","42351","43251","43521","45132","45231","45312","45321","51342","51432","52341","52431","53142","53241","53412","54231","54312","54321"};
const array<array<string,2>,20> req={{{"23","14"},{"23","14"},{"24","13"},{"23","13"},{"24","23"},{"24","13"},{"24","13"},{"24","13"},{"23","14"},{"24","14"},{"23","14"},{"23","13"},{"24","14"},{"24","13"},{"24","13"},{"14","13"},{"23","13"},{"24","14"},{"24","23"},{"24","13"}}};
int code(const array<int,5>& p){int out=0;for(int x:p)out=6*out+x;return out;}
int mask(const string&s){int r=0;for(char c:s)r|=1<<(c-'1');return r;}
struct Tuple{array<int,5> pos;int adjacent;};
int main(){
 array<array<int,16>,7776> table{};
 for(int i=0;i<20;i++){
   array<int,5> p{};for(int j=0;j<5;j++)p[j]=pats[i][j]-'0';
   for(int a=0;a<16;a++)for(auto s:req[i])if((a&mask(s))==mask(s))table[code(p)][a]++;
 }
 long long checked=0;long long maxv=0;
 for(int n=0;n<=9;n++){
   vector<Tuple> tuples;
   for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++)for(int e=d+1;e<n;e++){
      array<int,5> I={a,b,c,d,e};int m=0;for(int j=0;j<4;j++)if(I[j+1]==I[j]+1)m|=1<<j;
      if(__builtin_popcount((unsigned)m)>=2)tuples.push_back({I,m});
   }
   vector<int> w(n);iota(w.begin(),w.end(),0);long long count=0;
   do{
      int v=0;
      for(auto t:tuples){array<int,5> p={1,1,1,1,1};for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)if(w[t.pos[i]]<w[t.pos[j]])p[j]++;else p[i]++;v+=table[code(p)][t.adjacent];}
      if(v%2){cerr<<"PARITY FAILURE length "<<n<<" word ";for(int a:w)cerr<<a+1;cerr<<" value "<<v<<endl;return 1;}maxv=max(maxv,(long long)v);count++;
   }while(next_permutation(w.begin(),w.end()));
   checked+=count;cout<<"length "<<n<<": "<<count<<" PASS\n";
 }
 cout<<"TOTAL "<<checked<<" permutations, largest doubled value "<<maxv<<" PASS\n";
}
