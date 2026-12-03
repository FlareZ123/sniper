#include <bits/stdc++.h>
using namespace std;
using R=array<int32_t,4>;
const vector<uint32_t> orig={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
R mulx(R x){return {-x[3],x[0],x[1]-3*x[3],x[2]};}
R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
int main(int argc,char**argv){
 if(argc<3){cerr<<"usage path deleted...\n";return 1;}
 uint32_t D=0;for(int i=2;i<argc;i++)D|=1u<<atoi(argv[i]);vector<int> origind;for(int i=0;i<27;i++)if(!(D>>i&1))origind.push_back(i);int n=origind.size();assert(n<=22);
 vector<uint32_t>A(n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(orig[origind[i]]>>origind[j]&1)A[i]|=1u<<j;
 vector<R> res(1u<<n);res[0]={1,0,0,0};vector<pair<uint64_t,uint32_t>> vec;vec.reserve(1u<<n);int mx=0;
 for(uint32_t s=0;s<(1u<<n);s++){if(s){uint32_t t=s&(s-1);int v=__builtin_ctz(s);res[s]=add(res[t],mulx(res[t&A[v]]));}auto r=mulx(res[s]);uint64_t key=0;for(int i=0;i<4;i++){mx=max(mx,abs(r[i]));if(abs(r[i])>=32768){cerr<<"overflow "<<r[i]<<endl;return 2;}key|=uint64_t(uint16_t(r[i]))<<(16*i);}vec.emplace_back(key,s);}
 sort(vec.begin(),vec.end());vec.erase(unique(vec.begin(),vec.end(),[](auto a,auto b){return a.first==b.first;}),vec.end());auto target=res.back();for(auto& x:target)x=-x;
 cerr<<"base "<<n<<" unique "<<vec.size()<<" max "<<mx<<" target";for(auto x:target)cerr<<" "<<x;cerr<<"\n";
 ofstream out(argv[1],ios::binary);int32_t k=vec.size();out.write((char*)&k,4);out.write((char*)target.data(),16);out.write((char*)A.data(),4*n);for(auto [key,s]:vec){R r;for(int i=0;i<4;i++)r[i]=int16_t(key>>(16*i));out.write((char*)r.data(),16);out.write((char*)&s,4);}cerr<<"wrote "<<argv[1]<<endl;
}
