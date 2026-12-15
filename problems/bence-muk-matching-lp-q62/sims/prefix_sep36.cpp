#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <fstream>
#include <iostream>
#include <limits>
#include <vector>
#include <omp.h>
using namespace std;
struct Row {int e,a,b;};
int main(int argc,char**argv){
 if(argc!=6)return 2; int r=atoi(argv[1]),k=atoi(argv[2]),top=atoi(argv[3]); double tol=atof(argv[4]); int n=1<<k, all=n-1;
 vector<double>d1(n),d2(n),y(n);ifstream in(argv[5],ios::binary);in.read((char*)d1.data(),n*sizeof(double));in.read((char*)d2.data(),n*sizeof(double));in.read((char*)y.data(),n*sizeof(double));if(!in)return 3;
 vector<vector<Row>> rows(omp_get_max_threads()); long long queries=0,splits=0;double worst=0;
 #pragma omp parallel for schedule(dynamic,64) reduction(+:queries,splits) reduction(max:worst)
 for(int e=0;e<n;e++){
  if(y[e]<0)continue; queries++; int c=all^e;if(__builtin_popcount((unsigned)c)==2*r-1)c^=1u<<(31-__builtin_clz((unsigned)c));
  vector<pair<double,int>> best;best.reserve(top+1);
  int a=c; do{int b=c^a;double gap=y[e]-d1[a]-d2[b];splits++;worst=max(worst,gap);if(gap>tol){if((int)best.size()<top||gap>best.back().first){auto it=lower_bound(best.begin(),best.end(),make_pair(gap,a),[](auto u,auto v){return u.first!=v.first?u.first>v.first:u.second<v.second;});best.insert(it,{gap,a});if((int)best.size()>top)best.pop_back();}} if(a==0)break;a=(a-1)&c;}while(true);
  for(auto p:best)rows[omp_get_thread_num()].push_back({e,p.second,c^p.second});
 }
 cerr<<"queries "<<queries<<" splits "<<splits<<" worst "<<worst<<"\n";vector<Row> out;for(auto&v:rows)out.insert(out.end(),v.begin(),v.end());sort(out.begin(),out.end(),[](auto a,auto b){return a.e!=b.e?a.e<b.e:a.a<b.a;});cout.write((const char*)out.data(),out.size()*sizeof(Row));
}
