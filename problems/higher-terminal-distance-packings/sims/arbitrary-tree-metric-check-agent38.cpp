// Standalone test: compile in the same directory as bundled-tree-check-agent38.cpp.
#define main prior_bundled_test_main
#include "bundled-tree-check-agent38.cpp"
#undef main

struct ExpandedMetricEnum {
 vector<int>x; int p,h,z,n,r; vector<int>pruf,deg; vector<vector<int>>adj;
 ll accepted=0,best2=-1;
 ExpandedMetricEnum(vector<int>x,int h,int z):x(x),p(x.size()),h(h),z(z),n(p+h+z),r(accumulate(x.begin(),x.end(),0)),pruf(n-2),deg(n),adj(n){}
 bool even(int u){return u<p||u>=p+h;}
 int mass(int u,int prev){int m=u<p?x[u]:0;for(int v:adj[u])if(v!=prev)m+=mass(v,u);return m;}
 ll port(const vector<int>&b,int xi){vector<int>assigned(xi);ll best=-1;auto rec=[&](auto&&self,int j)->void{if(j==(int)b.size()){ll val=0,left=0;for(int k=0;k<xi-1;k++){left+=1+assigned[k];val+=P(left,r);}best=max(best,val);return;}for(int k=0;k<xi;k++){assigned[k]+=b[j];self(self,j+1);assigned[k]-=b[j];}};rec(rec,0);return best;}
 void check(){fill(deg.begin(),deg.end(),1);for(int v:pruf)deg[v]++;for(int i=p;i<n;i++)if(deg[i]<2)return;for(auto&a:adj)a.clear();auto add=[&](int a,int b){if(even(a)==even(b))return false;adj[a].push_back(b);adj[b].push_back(a);return true;};for(int v:pruf){int u=0;while(deg[u]!=1)u++;if(!add(u,v))return;deg[u]--;deg[v]--;}int a=-1,b=-1;for(int i=0;i<n;i++)if(deg[i]==1){if(a<0)a=i;else b=i;}if(!add(a,b))return;
  accepted++;ll W2=0;
  for(int i=0;i<n;i++)for(int j:adj[i])if(i<j)W2+=(i<p||j<p?2:1)*P(mass(i,j),r);
  for(int i=0;i<p;i++){vector<int>b;for(int j:adj[i])b.push_back(mass(j,i));W2+=2*port(b,x[i]);}
  best2=max(best2,W2);
 }
 void rec(int i){if(i==n-2){check();return;}for(int v=0;v<n;v++){pruf[i]=v;rec(i+1);}}
 ll run(){rec(0);assert(best2<=2*formula(x,h));return accepted;}
};
int main(){ll nt=0,nm=0;int comparisons=0;for(int p=2;p<=5;p++){for(int mask=0;mask<(1<<p);mask++){vector<int>x(p,1);for(int i=0;i<p;i++)x[i]+=mask>>i&1;if(mask>0 && !is_sorted(x.begin(),x.end()))continue;for(int s=1;s<=p-1;s++){Enum en(x,s);en.run();nt+=en.accepted;comparisons++;}}}
 for(int p=2;p<=4;p++)for(int mask=0;mask<(1<<p);mask++){vector<int>x(p,1);for(int i=0;i<p;i++)x[i]+=2*(mask>>i&1);if(mask>0&&!is_sorted(x.begin(),x.end()))continue;for(int h=1;h<=3;h++)for(int z=0;z<h;z++){ExpandedMetricEnum en(x,h,z);nm+=en.run();comparisons++;}}
 for(int p=2;p<=12;p++)for(int t=1;t<=3;t++)for(int s=p-1;s<=p+1;s++){assert(formula(vector<int>(p,t),s)==uniform_formula(p,t,s));comparisons++;}
 cout<<"ordinary skeleton checks="<<nt<<" expanded half-grid skeleton checks="<<nm<<" comparisons="<<comparisons<<endl;
}
