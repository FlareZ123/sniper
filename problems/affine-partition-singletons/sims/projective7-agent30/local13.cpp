#define main orig_main
#include "projective7.cpp"
#undef main
int main(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++){if(!md(a*d-b*c))continue;int f=a?a:b?b:c?c:d;if(f!=1)continue;array<int,18> p;for(int x=0;x<17;x++){int n=md(a*x+b),den=md(c*x+d);p[x]=den?md(n*inv[den]):17;}p[17]=c?md(a*inv[c]):17;pgl.push_back(p);}
assert(pgl.size()==4896);long long tests=0,hits=0,profs=0;for(int c:{7,8}){auto reps=orbits(c);map<vector<int>,long long> cnt,pass;int o=0;for(Mask A:reps){vector<int> R,E;for(int x=0;x<18;x++)if(A>>x&1)R.push_back(x);else if(x<17)E.push_back(x);auto G=graphs(A,-1);vector<Graph> F;for(auto g:G){bool ok=true;for(int a=0;a<17&&ok;a++){int n[17]{};for(int x:E)if(++n[md(g.z[x]-a*x)]>6){ok=false;break;}}if(ok)F.push_back(g);}vector<vector<int>> exps;vector<int> w;auto rec=[&](auto&&self,int s,int i)->void{if(i==c){if(!s)exps.push_back(w);return;}for(int k=1;k<=5;k++)if(s-k>=c-i-1&&s-k<=5*(c-i-1)){w.push_back(k);self(self,s-k,i+1);w.pop_back();}};rec(rec,12,0);
 vector<array<int,17>> Ws;for(auto w:exps){array<int,17> W{};for(int x:E){int v=1;for(int i=0;i<c;i++)if(R[i]!=17)v=v*ipow(md(x-R[i]),w[i])%17;W[x]=v;}Ws.push_back(W);auto p=w;sort(p.begin(),p.end(),greater<int>());cnt[p]++;}vector<int> yes(exps.size());
 for(auto g:F){int M[14][17]{};int n=0;for(int j=1;j<=4;j++)for(int k=0;k<=4-j;k++){for(int x:E)M[n][x]=ipow(x,k)*ipow(g.z[x],j)%17;n++;}for(int i=0;i<(int)Ws.size();i++){if(yes[i])continue;tests++;bool ok=true;for(int j=0;j<n;j++){int s=0;for(int x:E)s+=Ws[i][x]*M[j][x];if(s%17){ok=false;break;}}if(ok){yes[i]=1;hits++;}}}
 for(int i=0;i<(int)Ws.size();i++)if(yes[i]){auto p=exps[i];sort(p.begin(),p.end(),greater<int>());pass[p]++;cout<<c<<" "<<A;for(int w:exps[i])cout<<" "<<w;cout<<"\n";}
 cerr<<c<<" orbit "<<o++<<"/"<<reps.size()<<" G "<<G.size()<<" F "<<F.size()<<" hits "<<accumulate(yes.begin(),yes.end(),0)<<"\n";
 }for(auto [p,n]:cnt){cerr<<"profile";for(int w:p)cerr<<" "<<w;cerr<<" -> "<<pass[p]<<" / "<<n<<"\n";}cerr<<"totals "<<tests<<" "<<hits<<"\n";}
}
