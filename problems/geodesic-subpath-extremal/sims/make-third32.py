from pathlib import Path
s=Path('color32.cpp').read_text()
s=s.replace('int p,q;ColorBound&B;vector<vector<vector<Prof>>> exact;', 'int p,q;ColorBound&B;const SigTable&sig;using Key=tuple<int,int,int>;map<tuple<int,int,int>,vector<map<Key,Z>>> thirdCache;vector<vector<vector<Prof>>> exact;')
s=s.replace(':p(p),q(q),B(B),exact', ':p(p),q(q),B(B),sig(S),exact')
anchor='\n};\nstruct Cut{'
new=r'''
 // Refine the internal-through-root cap by missing entries of the L2--L3 matrix.
 const vector<map<Key,Z>>& third(int a,int b,int c){
  auto key=make_tuple(a,b,c);auto it=thirdCache.find(key);if(it!=thirdCache.end())return it->second;
  int maxM=(b-1)*c;vector<map<Key,Z>> out(maxM+1);
  map<tuple<int,int,int>,vector<Z>> pairCaps;
  for(int u=0;u<=b;u++)for(int w=u;u+w<=b;w++)for(int v=0;v+u+w<=b;v++){
   vector<Z> caps(maxM+1,-1);
   for(int tx=0;tx<=c;tx++)for(int ty=0;tx+ty<=c;ty++){
    int m=(w+v)*tx+(u+v)*ty;if(m>maxM)continue;
    if((!u&&tx)||(!w&&ty))continue;
    Z val=0;for(int i=0;i<=p-1-b;i++)for(int j=0;j<=q-a-c;j++)val=max(val,(1+u+u*tx*B.G[i][j])*(1+w+w*ty*B.G[p-1-b-i][q-a-c-j]));
    caps[m]=max(caps[m],val);
   }
   for(int m=1;m<=maxM;m++)caps[m]=max(caps[m],caps[m-1]);for(auto&z:caps)z=min(z,B.P[p-1-v][q-a]);pairCaps[{u,w,v}]=move(caps);
  }
  for(auto&t:sig[a][b]){Key k={t.S,t.h,t.flags};for(int m=0;m<=maxM;m++){Z I=0;for(auto v:t.cnt)I+=pairCaps[{v.u,v.w,v.c}][m];out[m][k]=max(out[m][k],I);}}
  return thirdCache.emplace(key,move(out)).first->second;
 }
'''
assert s.count(anchor)==1;s=s.replace(anchor,new+anchor)
s=s.replace('const Local&L=loc[c]','Local&L=loc[c]')
old='auto test=[&](int S,int h,Z I){Z q=min(cap,1+a+eval(fs,S,S-h));if(q+min(genI,I)>=threshold)root=max(root,q);};'
new=r'''auto test=[&](int S,int h,Z I,int actualFlags=-1){Z q=min(cap,1+a+eval(fs,S,S-h));if(q+min(genI,I)<threshold||q<=root)return;
      if(actualFlags<0||a>4||b>6||n<34){root=max(root,q);return;}
      int X=x+(c?0:b),Y=y+(c?b:0);if(X==p&&Y==this->q){root=max(root,q);return;}
      for(int d=1;d<=opp-a;d++){
       const Cut&cut3=cuts[X][Y][c][b][d];if(!cut3.feasible)continue;
       int ff=flag(X,Y,c,b,d);bool rr=ff&1,cc=ff&2,ii=(canon?cut3.noncan:cut3.all)<K;
       if(b==1&&(ff||ii))continue;if(d==1&&cc)continue;
       const auto&f3=dp[X+(c?d:0)][Y+(c?0:d)][1-c][d];if(f3.empty())continue;
       Z S3=d*S,T3=(d-1)*S;
       if(ii)S3=min(S3,Z(d)*S-h);
       if(rr){S3=min(S3,Z(d)*(S-h));T3=min(T3,Z(d-1)*(S-h));}
       if(cc){S3=min(S3,Z(d-1)*S);T3=min(T3,Z(d-2)*S+(S-h));}
       if(rr&&cc){S3=min(S3,Z(S)+(d-2)*(S-h));T3=min(T3,Z(d-1)*(S-h));}
       auto eval3=[&](Z SS){if(SS<d*h)return Z(-1);Z TT=min(T3,SS-h);return min(q,1+a+S+eval(f3,SS,TT));};
       if(d>6){Z Q=eval3(S3);if(Q+min(genI,I)>=threshold)root=max(root,Q);continue;}
       const auto&caps=L.third(a,b,d);int lo=max({ii?1:0,rr?d:0,cc?b:0});
       for(int m=lo;m<(int)caps.size();m++){Z Q=eval3(min(S3,Z(d)*S-h*m));if(Q<=root)break;auto it=caps[m].find({S,h,actualFlags});assert(it!=caps[m].end());if(Q+min({genI,I,it->second})>=threshold)root=max(root,Q);}
      }
     };'''
assert s.count(old)==1;s=s.replace(old,new).replace('test(z.S,z.h,z.I);','test(z.S,z.h,z.I,z.flags);')
Path('color-third32.cpp').write_text(s)
