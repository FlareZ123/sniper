// Literal identity verifier for the higher-shell representatives.
// g++ -O3 -std=c++17 check_higher_shell86.cpp -o check_shell
// ./check_shell shell_positive14.txt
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
using ll=long long;
struct Term {int c,k,p,b,l,r;};
int code(const vector<int>&w){int p=0;for(int x:w){int a=1;for(int y:w)a+=y<x;p=10*p+a;}return p;}
int mak(const vector<int>&v){int M=0,m=v.size();for(int i=0;i+1<m;++i)if(v[i]>v[i+1]){++M;for(int j=0;j<i;++j)M+=v[j]<v[i+1];for(int j=i+2;j<m;++j)M+=v[j]<v[i];}return M;}
int formula(const vector<int>&w,int row){int a=w.front();vector<int>v(w.begin()+1,w.end());int m=v.size(),L=a-1,H=m-L,I=v.front()<a,J=v.back()<a,x=v.front()-(v.front()>a),y=v.back()-(v.back()>a),K=0,D=0,C=0;
 for(int j=0;j+1<m;++j){K+=v[j]>v[j+1]&&v[j+1]<a;D+=v[j]>v[j+1]&&v[j+1]>a;C+=v[j]>a&&a>v[j+1];}int h=C+1-J,g;
 switch(row){case 31:g=(L+1)*I+(H-L)*J+K;break;case 33:g=2*L*I+(1-I)*x-L*J-h;break;case 34:g=L+L*(I-J);break;case 36:g=L;break;case 42:g=I?H+x:x-L-1;break;case 43:g=K+(H+1)*I;break;case 45:g=H-h-D+2*L*I-L*J;break;case 51:g=H-h-D+L*J;break;case 52:g=J?L:y-L-1;break;default:abort();}return mak(v)+g;}
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);assert(in);string line;vector<vector<Term>> rows;vector<int>q;
 while(getline(in,line)){if(line.empty()||line[0]=='#')continue;auto a=line.find('|'),b=line.find('|',a+1);assert(a!=string::npos);q.push_back(stoi(line.substr(0,a)));string terms=line.substr((b==string::npos?a:b)+1);istringstream s(terms);string t;vector<Term>row;
 while(s>>t){size_t i=t.find(':');assert(i!=string::npos);int c=stoi(t.substr(0,i));string p=t.substr(i+1);bool l=p.front()=='^',r=p.back()=='$';int k=0,v=0,mask=0;bool prev=false;for(char x:p){if(x>='1'&&x<='4'){if(prev)mask|=1<<(k-1);++k;v=10*v+(x-'0');prev=true;}else prev=false;}assert(k>=1&&k<=4&&c>0);row.push_back({c,k,v,mask,l,r});}rows.push_back(row);}
 assert(rows.size()==52);assert(q[28]==96&&q[30]==120&&q[44]==144);
 vector<pair<int,int>> pairs={{31,32},{33,39},{34,38},{36,40},{42,37},{43,41},{45,48},{51,49},{52,46}};
 vector<int> want;for(auto [i,j]:pairs){want.push_back(i);want.push_back(j);}
 map<array<int,5>,int>idx;vector<array<int,5>> pats;for(int i:want)for(auto t:rows[i-1]){array<int,5>p={t.k,t.p,t.b,t.l,t.r};if(!idx.count(p)){idx[p]=pats.size();pats.push_back(p);}}
 vector<vector<pair<int,int>>>terms;for(int i:want){vector<pair<int,int>>v;for(auto t:rows[i-1])v.push_back({idx.at({t.k,t.p,t.b,t.l,t.r}),t.c});terms.push_back(v);}
 for(int n=4;n<=9;++n){struct Pos{vector<int>pos;map<int,vector<int>> byCode;};vector<Pos>pvec;
 for(int k=1;k<=4;++k){vector<int>p(k);iota(p.begin(),p.end(),0);while(true){Pos a;a.pos=p;int b=0;for(int j=1;j<k;++j)if(p[j]==p[j-1]+1)b|=1<<(j-1);for(int id=0;id<(int)pats.size();++id){auto u=pats[id];if(u[0]==k&&(u[2]&b)==u[2]&&(!u[3]||p.front()==0)&&(!u[4]||p.back()==n-1))a.byCode[u[1]].push_back(id);}if(!a.byCode.empty())pvec.push_back(a);int j=k-1;while(j>=0&&p[j]==n-k+j)--j;if(j<0)break;++p[j];for(int t=j+1;t<k;++t)p[t]=p[t-1]+1;}}
 vector<int>w(n);iota(w.begin(),w.end(),1);ll count=0;do{vector<int>C(pats.size());for(auto const&a:pvec){vector<int>v;for(int i:a.pos)v.push_back(w[i]);auto f=a.byCode.find(code(v));if(f!=a.byCode.end())for(int id:f->second)++C[id];}vector<int>rev(w.rbegin(),w.rend());for(int j=0;j<(int)pairs.size();++j){int val=0,vr=0;for(auto [i,c]:terms[2*j])val+=c*C[i];for(auto [i,c]:terms[2*j+1])vr+=c*C[i];assert(val==formula(w,pairs[j].first));assert(vr==n*(n-1)/2-formula(rev,pairs[j].first));}++count;}while(next_permutation(w.begin(),w.end()));cout<<"n="<<n<<" words="<<count<<" identities="<<count*want.size()<<endl;}
 cout<<"PASS higher-shell identities"<<endl;
}
