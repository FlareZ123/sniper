#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
// Independent verifier: row reduction of the r x k binary matrix,
// rather than the generator's column-basis computation.
int main(int argc,char**argv){if(argc!=2)return 2;int r=atoi(argv[1]);if(r<2||r>24)return 2;uint32_t q=1u<<r;vector<unsigned char> seen(q);string line;uint64_t total=0,count=0,digest=14695981039346656037ULL;
 while(getline(cin,line)){istringstream ss(line);vector<uint32_t> v;uint32_t x,s=0;while(ss>>x){if(x==0||x>=q||seen[x])return 3;seen[x]=1;s^=x;v.push_back(x);digest^=x;digest*=1099511628211ULL;}if(!ss.eof()||s||v.size()<3||v.size()>size_t(r+1))return 4;
 uint32_t rows[32]={};for(int i=0;i<r;i++)for(size_t j=0;j<v.size();j++)if(v[j]>>i&1)rows[i]|=1u<<j;
 int rank=0;for(size_t j=0;j<v.size();j++){int p=rank;while(p<r&&!(rows[p]>>j&1))p++;if(p==r)continue;swap(rows[p],rows[rank]);for(int i=rank+1;i<r;i++)if(rows[i]>>j&1)rows[i]^=rows[rank];rank++;}
 if(rank+1!=int(v.size()))return 5;total+=v.size();count++;digest*=1099511628211ULL;
 }
 if(total!=q-1||count!=(q-1+r)/(r+1))return 6;for(uint32_t x=1;x<q;x++)if(!seen[x])return 7;cout<<"VERIFIED rank="<<r<<" count="<<count<<" total="<<total<<" digest="<<hex<<digest<<dec<<"\n";
}
