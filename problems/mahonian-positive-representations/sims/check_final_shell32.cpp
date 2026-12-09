// Literal verification against the pinned shell_positive14.txt table.
// g++ -O3 -std=c++17 check_final_shell32.cpp -o check_final_shell32
// ./check_final_shell32 shell_positive14.txt
#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
struct Term{int k,code,mask,l,r,c;};
int code(const vector<int>&w){int p=0;for(int x:w){int a=1;for(int y:w)a+=y<x;p=10*p+a;}return p;}
int mak(const vector<int>&v){int M=0;for(int i=0;i+1<(int)v.size();++i)if(v[i]>v[i+1]){++M;for(int j=0;j<i;++j)M+=v[j]<v[i+1];for(int j=i+2;j<(int)v.size();++j)M+=v[j]<v[i];}return M;}
array<int,4> formulas(const vector<int>&w){
 int m=w.size()-2,a=w.front(),d=w.back(),e=a<d,A=a-2+e,D=d-1-e;
 vector<int>v(w.begin()+1,w.end()-1);for(int&x:v)x-=(x>a)+(x>d);
 int x=v.front(),y=v.back(),IA=x<=A,ID=x<=D,JA=y<=A,JD=y<=D;
 int hA=1-JA,hD=1-JD,KA=0,KD=0;
 for(int j=0;j+1<m;++j){int u=v[j],t=v[j+1];hA+=u>A&&t<=A;hD+=u>D&&t<=D;KA+=u>t&&t>A;KD+=u>t&&t>D;}
 int M=mak(v),f=IA?A:x-A-1;
 int F29=M+m+1-D*JD-hD-ID+f+1-e;
 return {F29,F29+(1-e)*(2*D-A),M+A+KA+KD-hA+2*hD+(1-e)*ID-e*JA+e,M+2*m-2*A+D+e-KA-KD-hD+(2*A+1)*IA-(2*D+1)*JD};
}
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);assert(in);string line;vector<vector<Term>>rows;while(getline(in,line)){if(line.empty()||line[0]=='#')continue;auto a=line.find('|'),b=line.find('|',a+1);assert(b!=string::npos);istringstream s(line.substr(b+1));string t;vector<Term>row;while(s>>t){size_t i=t.find(':');assert(i!=string::npos);int c=stoi(t.substr(0,i));string p=t.substr(i+1);int k=0,v=0,mask=0;bool prev=false;for(char x:p){if(x>='1'&&x<='4'){if(prev)mask|=1<<(k-1);++k;v=10*v+(x-'0');prev=true;}else prev=false;}row.push_back({k,v,mask,p.front()=='^',p.back()=='$',c});}rows.push_back(row);}assert(rows.size()==52);
 vector<int>ids={29,30,35,44,47,50};map<array<int,5>,int>idx;vector<array<int,5>>pats;vector<vector<pair<int,int>>>terms;
 for(int id:ids){vector<pair<int,int>>r;for(auto t:rows[id-1]){array<int,5>p={t.k,t.code,t.mask,t.l,t.r};if(!idx.count(p)){idx[p]=pats.size();pats.push_back(p);}r.push_back({idx[p],t.c});}terms.push_back(r);}
 long long total=0;
 for(int n=4;n<=9;++n){struct Pos{vector<int>pos;map<int,vector<int>>byCode;};vector<Pos>pvec;
 for(int k=1;k<=4;++k){vector<int>p(k);iota(p.begin(),p.end(),0);while(true){Pos a;a.pos=p;int b=0;for(int j=1;j<k;++j)if(p[j]==p[j-1]+1)b|=1<<(j-1);for(int id=0;id<(int)pats.size();++id){auto u=pats[id];if(u[0]==k&&(u[2]&b)==u[2]&&(!u[3]||p.front()==0)&&(!u[4]||p.back()==n-1))a.byCode[u[1]].push_back(id);}if(!a.byCode.empty())pvec.push_back(a);int j=k-1;while(j>=0&&p[j]==n-k+j)--j;if(j<0)break;++p[j];for(int t=j+1;t<k;++t)p[t]=p[t-1]+1;}}
 vector<int>w(n);iota(w.begin(),w.end(),1);long long count=0;vector<int>target={1};for(int i=1;i<=n;++i){vector<int>t(target.size()+i-1);for(int j=0;j<(int)target.size();++j)for(int k=0;k<i;++k)t[j+k]+=target[j];target=t;}vector<vector<int>>hist(6,vector<int>(target.size()));
 do{vector<int>C(pats.size());for(auto const&a:pvec){vector<int>v;for(int i:a.pos)v.push_back(w[i]);auto f=a.byCode.find(code(v));if(f!=a.byCode.end())for(int id:f->second)++C[id];}auto f=formulas(w);vector<int>rev(w.rbegin(),w.rend());auto g=formulas(rev);int N=n*(n-1)/2;array<int,6>expect={f[0],N-g[0],f[1],N-g[1],f[2],f[3]};for(int j=0;j<6;++j){int val=0;for(auto [i,c]:terms[j])val+=c*C[i];assert(val==expect[j]);assert(val>=0&&val<(int)target.size());++hist[j][val];}++count;}while(next_permutation(w.begin(),w.end()));for(auto&h:hist)assert(h==target);total+=6*count;cout<<"n="<<n<<" words="<<count<<" identities="<<6*count<<" histograms=PASS\n";}
 cout<<"PASS "<<total<<" literal identities\n";
}
