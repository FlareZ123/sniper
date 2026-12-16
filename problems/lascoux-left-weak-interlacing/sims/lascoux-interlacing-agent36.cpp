#include <gmpxx.h>
#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using Z=mpz_class;using P=vector<Z>;
void trim(P& a){while(!a.empty()&&a.back()==0)a.pop_back();}
void primitive(P& a){trim(a);Z g=0;for(auto& x:a){mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),x.get_mpz_t());if(g==1)return;}if(g>1)for(auto& x:a)mpz_divexact(x.get_mpz_t(),x.get_mpz_t(),g.get_mpz_t());}
P prem(P a,const P& b){assert(!b.empty()&&b.back()>0);while(a.size()>=b.size()){int s=a.size()-b.size();Z lc=a.back();for(auto&x:a)x*=b.back();for(int i=0;i<(int)b.size();i++)mpz_submul(a[i+s].get_mpz_t(),lc.get_mpz_t(),b[i].get_mpz_t());primitive(a);}return a;}
void neg(P& a){for(auto& x:a)x=-x;}
// Positive leading, consecutive degree drop until gcd; exact signed PRS.
bool chain(P a,P b){if(b.empty())return true;primitive(a);primitive(b);while(!b.empty()){if(b.back()<=0||a.size()!=b.size()+1)return false;P c=prem(a,b);neg(c);a=move(b);b=move(c);}return true;}
bool rr(const P& a){if(a.size()<2)return true;P b(a.size()-1);for(int i=1;i<(int)a.size();i++)b[i-1]=a[i]*i;return chain(a,b);}
int inter(const P& f,const P& g){if(g.size()<f.size()||g.size()>f.size()+1)return 0;P h=prem(g,f);if(h.empty())return 3;int r=1;if(h.back()>0){if(g.size()>f.size())return 0;r=2;}else neg(h);return chain(f,h)?r:0;}
int main(int argc,char** argv){assert(argc>=2);ifstream in(argv[1]);string l,w;int d;map<string,P> rows;while(getline(in,l)){istringstream ss(l);if(!(ss>>w>>d))continue;P f;Z a;while(ss>>a)f.push_back(a);assert(!f.empty()&&f.back()>0&&f[0]==1&&f.size()<=size_t(d+1));Z sum=0;for(auto& v:f){assert(v>=0);sum+=v;}assert(sum>0);int len=0;for(int i=0;i<(int)w.size();i++)for(int j=i+1;j<(int)w.size();j++)len+=w[i]>w[j];assert(len==d);assert(rows.emplace(w,move(f)).second);}
 vector<string> names;for(auto& [w,f]:rows)names.push_back(w);assert(!names.empty());int n=names[0].size(),N=names.size();string expected;for(int i=0;i<n;i++)expected+=char('1'+i);for(auto w:names){sort(w.begin(),w.end());assert(w==expected);}
 long long rfail=0,left=0,right=0,lfail=0,rf=0,lrev=0,rrev=0,lcom=0,rcom=0;
 #pragma omp parallel for reduction(+:rfail,left,right,lfail,rf,lrev,rrev,lcom,rcom) schedule(dynamic,32)
 for(int id=0;id<N;id++){const string& w=names[id];const P&f=rows.at(w);if(!rr(f)){
  ++rfail;
  #pragma omp critical
  {cerr<<"NONREAL "<<w<<"\n";}
 }
 for(int k=0;k<2;k++)for(int i=0;i<n-1;i++){int p=k?w.find('1'+i):i,q=k?w.find('2'+i):i+1;if(p>q||w[p]>w[q])continue;string v=w;swap(v[p],v[q]);auto it=rows.find(v);if(it==rows.end())continue;int res=inter(f,it->second);if(k){++left;lfail+=!res;lrev+=res==2;lcom+=res==3;}else{++right;rf+=!res;rrev+=res==2;rcom+=res==3;}
 if(!res){
 #pragma omp critical
 {cerr<<"FAIL "<<(k?'L':'R')<<" "<<w<<" "<<v<<"\n";}}
 }
 }
 cout<<"rows "<<N<<" RR failures "<<rfail<<" left edges "<<left<<" failures "<<lfail<<" reversed "<<lrev<<" divisible "<<lcom<<" right edges "<<right<<" failures "<<rf<<" reversed "<<rrev<<" divisible "<<rcom<<"\n";
}
